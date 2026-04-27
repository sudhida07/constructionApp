@isTest
private class ConstructionBudgetTest {

    @TestSetup
    static void setup() {
        ConstructionBudgetTestFactory.seedAll();
    }

    @isTest
    static void testProjectCreation() {
        List<Project__c> projects = [SELECT Id, Name, Status__c, Budget_Approved__c FROM Project__c ORDER BY Name];
        System.assertEquals(7, projects.size(), 'Expected 7 seed projects');
    }

    @isTest
    static void testCostRollup() {
        Project__c denver = [
            SELECT Id, Total_Costs__c, Budget_Approved__c, Variance__c, Percent_Budget_Used__c
            FROM Project__c WHERE Name = 'Denver HVAC Modernization' LIMIT 1
        ];
        System.assert(denver.Total_Costs__c > 0, 'Total costs should roll up');
        System.assertEquals(
            denver.Budget_Approved__c - denver.Total_Costs__c,
            denver.Variance__c,
            'Variance formula incorrect'
        );
    }

    @isTest
    static void testBudgetExceededFlow() {
        Project__c p = new Project__c(
            Name = 'Test Exceeded Project',
            Status__c = 'Active',
            Budget_Approved__c = 1000
        );
        insert p;

        Cost__c c = new Cost__c(
            Name = 'Over budget cost',
            Project__c = p.Id,
            Amount__c = 1500,
            Category__c = 'Materials'
        );
        insert c;

        Test.startTest();
        // Re-query to allow flow to run
        p = [SELECT Id, Total_Costs__c, Budget_Exceeded__c FROM Project__c WHERE Id = :p.Id];
        Test.stopTest();

        System.assertEquals(1500, p.Total_Costs__c, 'Total costs should be 1500');
    }

    @isTest
    static void testStatusSyncFlow() {
        Project__c p = new Project__c(
            Name = 'Completion Test Project',
            Status__c = 'Active',
            Budget_Approved__c = 50000
        );
        insert p;

        Test.startTest();
        p.Actual_Completion_Date__c = Date.today();
        update p;
        Test.stopTest();

        p = [SELECT Status__c FROM Project__c WHERE Id = :p.Id];
        System.assertEquals('Completed', p.Status__c, 'Status should auto-set to Completed');
    }

    @isTest
    static void testCostCategories() {
        List<Cost__c> costs = [SELECT Id, Category__c, Amount__c FROM Cost__c];
        System.assert(costs.size() >= 5, 'Expected at least 5 seed costs');
        Set<String> categories = new Set<String>();
        for (Cost__c c : costs) {
            categories.add(c.Category__c);
        }
        System.assert(categories.contains('Materials'), 'Expected Materials category');
        System.assert(categories.contains('Commissioning'), 'Expected Commissioning category');
    }
}
