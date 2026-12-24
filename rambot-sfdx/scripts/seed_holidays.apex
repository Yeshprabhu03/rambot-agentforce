// Weekdays Fordham is closed, from its 2026-27 academic calendars (fordham.edu). Safe to rerun: skips dates already there.
// Admissions can edit these in Setup > Holidays.
Map<Date, String> closed = new Map<Date, String>{
    Date.newInstance(2026, 12, 24) => 'Christmas Recess', Date.newInstance(2026, 12, 25) => 'Christmas Recess',
    Date.newInstance(2026, 12, 28) => 'Christmas Recess', Date.newInstance(2026, 12, 29) => 'Christmas Recess',
    Date.newInstance(2026, 12, 30) => 'Christmas Recess', Date.newInstance(2026, 12, 31) => 'Christmas Recess',
    Date.newInstance(2027, 1, 1) => 'Christmas Recess', Date.newInstance(2027, 1, 18) => 'Martin Luther King Jr. Day',
    Date.newInstance(2027, 2, 15) => 'Presidents\' Day', Date.newInstance(2027, 3, 25) => 'Easter Recess',
    Date.newInstance(2027, 3, 26) => 'Easter Recess', Date.newInstance(2027, 3, 29) => 'Easter Recess',
    Date.newInstance(2027, 5, 31) => 'Memorial Day', Date.newInstance(2027, 6, 18) => 'Juneteenth',
    Date.newInstance(2027, 7, 5) => 'Independence Day' };
for (Holiday h : [SELECT ActivityDate FROM Holiday WHERE ActivityDate IN :closed.keySet()]) closed.remove(h.ActivityDate);
List<Holiday> add = new List<Holiday>();
for (Date d : closed.keySet()) add.add(new Holiday(Name = closed.get(d), ActivityDate = d, IsAllDay = true));
insert add;
System.debug('Holidays added: ' + add.size());
