trigger PreventFutureDates on Investment__c (before insert, before update) {
    for (Investment__c inv : Trigger.new) {
        // Only check if Investment_Date__c is not null
        if (inv.Investment_Date__c != null && inv.Investment_Date__c > Date.today()) {
            inv.addError('Investment Date cannot be in the future.');
        }
    }
}