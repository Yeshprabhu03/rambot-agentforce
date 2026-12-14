# Demo: RamBot on Agentforce (3–4 minutes, value first)

**Use for:** Tarang (Thu 12 Nov, 2 PM) if he asks for a quick demo; base for the discovery/demo panels at all three Salesforce teams.
**Updated 12 Nov** for the current build (recruiting pivot, lead capture, new org). The old v2 subagent-tour version is replaced: a VP wants to see the business outcome, not the builder.

## The rule for this demo
Show the **customer's journey and the business result**, not the configuration. One question per value point. Open the builder or a trace only if he asks "How does it work?"

## Story (say it, don't show anything yet), ~20s
"Picture a small admissions team. Prospective students have questions about programs, cost and deadlines, especially international students, and most website visitors leave without ever talking to anyone. The goal: answer instantly with exact facts, turn interested visitors into leads, and hand off to a human when it matters."

## Flow

| Time | Value point | Do this | Say this |
|---|---|---|---|
| 0:20–1:00 | **Instant, exact answers** | On the **live web chat**, ask a program + cost question (e.g., an MSBA question with "what would it cost me?") | "Tuition isn't guessed by the AI. It comes from program records, so it's exact and current." |
| 1:00–1:40 | **Visitor → lead** (the money shot) | Ask about upcoming info sessions, then "register me and have a counselor follow up" + give a test name/email | "That's the moment most websites lose the visitor." |
| 1:40–2:10 | **Proof in Salesforce** | Switch to Salesforce: open the new **Lead** — owner Admissions Advisors queue, source RamBot Web Chat, counselor note, campaign history, summary email | "The team starts the next morning with a qualified lead and full context, not an anonymous visitor." |
| 2:10–2:40 | **Trust / guardrails** | Ask application status with a wrong email, then the right number + email | "It won't reveal anything until the applicant is verified, and the agent can only read applications, never edit them." |
| 2:40–3:00 | **Human handoff** | Ask to talk to a person | "When it should hand off, it does, with a summary through Omni-Channel." |
| 3:00–3:30 | **Value + SMB close** | Stop sharing | "For an SMB, it's the same pattern: answer the repeat questions, capture the lead after hours, hand off cleanly. In discovery I'd size it with their numbers: question volume, response time, and how many leads go cold." |

If he asks how you know it works: "A 42-case regression suite: 100% routing, about 93% response accuracy, and I check action traces against source data, not just the AI grader."

## Before 2 PM today (must do)
- [ ] **Run the whole flow once on the live web chat in the org you'll demo from.** The agent was moved to a new org on 7 Nov; confirm the web chat, lead capture, email summary and Omni-Channel handoff all work there. If the live chat isn't set up in the new org, demo in the builder's Preview and say so.
- [ ] Pre-write every demo question in a note (exact wording, test name and a test email you control). No typing on the fly.
- [ ] Have the Lead list view and the Service Console open in tabs, ready to switch.
- [ ] Use a fresh chat session: long chats were where the old router bug showed up.
- [ ] Close unrelated browser tabs and notifications before screen-sharing.
- [ ] Backup: if anything fails live, say "Let me show you the result from my test run" and open an existing lead (e.g., Rohan Mehta).

## If he only has 60 seconds
Skip the guardrail and handoff steps: question → lead → the Lead record in Salesforce → value close.
