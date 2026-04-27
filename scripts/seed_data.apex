// Anonymous Apex: seed Construction Budget Tracker with sample data
ConstructionBudgetTestFactory.seedAll();
System.debug('Seed complete: ' + [SELECT COUNT() FROM Project__c] + ' projects, ' + [SELECT COUNT() FROM Cost__c] + ' costs.');
