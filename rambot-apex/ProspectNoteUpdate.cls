// Agent action: keeps the counselor note on a Lead current for the rest of the chat that created it.
// Each chat keeps one note line. An update replaces that line only if it is still exactly what RamBot saved;
// if a counselor has edited it, the new note is added underneath so their edit is never overwritten.
// User mode everywhere.
public with sharing class ProspectNoteUpdate {
    static final Integer NOTE_MAX = 1000;

    public class Request {
        @InvocableVariable(label='Lead Id' description='The lead saved earlier in this chat. Always comes from the agent variable, never from the student.' required=true)
        public String leadId;
        @InvocableVariable(label='Current Note' description='The note line RamBot last saved for this chat. Blank if there is none yet.')
        public String currentNote;
        @InvocableVariable(label='Conversation Notes' description='The complete, rewritten note for the counselor.' required=true)
        public String notes;
        @InvocableVariable(label='Program Interest' description='Optional: the program(s) the student is interested in now.')
        public String programInterest;
    }

    public class Response {
        @InvocableVariable(label='Updated' description='true only if the note was saved.')
        public Boolean updated;
        @InvocableVariable(label='Saved Note' description='The note line now on the lead for this chat.')
        public String savedNote;
    }

    @InvocableMethod(label='Update Prospect Note' description='Rewrites the counselor note on the lead saved earlier in this chat when the student shares something new.')
    public static List<Response> updateNote(List<Request> requests) {
        List<Response> out = new List<Response>();
        for (Request req : requests) {
            Response res = new Response();
            res.updated = false;
            res.savedNote = req.currentNote == null ? '' : req.currentNote;
            try {
                List<Lead> leads = [SELECT Id, Description FROM Lead WHERE Id = :req.leadId AND IsConverted = false AND LeadSource = 'RamBot Web Chat' WITH USER_MODE LIMIT 1];
                if (!leads.isEmpty() && String.isNotBlank(req.notes)) {
                    Lead l = leads[0];
                    String line = noteLine(req.notes);
                    l.Description = replaceLine(l.Description, req.currentNote, line);
                    if (String.isNotBlank(req.programInterest)) l.Program_Interest__c = req.programInterest.left(120);
                    update as user l;
                    res.updated = true;
                    res.savedNote = line;
                }
            } catch (Exception e) {
                System.debug(LoggingLevel.ERROR, 'Lead note not updated: ' + e.getMessage());
            }
            out.add(res);
        }
        return out;
    }

    // One line per note, so a chat's note can be found again and replaced.
    public static String noteLine(String notes) {
        return 'RamBot ' + Datetime.now().format('yyyy-MM-dd HH:mm') + ': ' + notes.replaceAll('\\s+', ' ').trim().left(NOTE_MAX);
    }

    public static String replaceLine(String description, String oldLine, String newLine) {
        if (String.isBlank(description)) return newLine;
        List<String> lines = description.replace('\r\n', '\n').split('\n');
        Integer at = String.isBlank(oldLine) ? -1 : lines.indexOf(oldLine);
        if (at < 0) lines.add(newLine);
        else lines[at] = newLine;
        return String.join(lines, '\n').left(32000);
    }
}