@isTest
public class ConstructionBudgetTestFactory {

    public static List<Project__c> createProjects(Boolean doInsert) {
        List<Project__c> projects = new List<Project__c>{
            new Project__c(
                Name = 'Denver HVAC Modernization',
                Status__c = 'Active',
                Location__c = 'Denver, CO',
                Project_Type__c = 'HVAC',
                Start_Date__c = Date.newInstance(2025, 1, 15),
                Target_Completion_Date__c = Date.newInstance(2025, 8, 30),
                Budget_Approved__c = 185000
            ),
            new Project__c(
                Name = 'Seattle ADA Ramp & Entry',
                Status__c = 'Active',
                Location__c = 'Seattle, WA',
                Project_Type__c = 'ADA/Accessibility',
                Start_Date__c = Date.newInstance(2025, 2, 1),
                Target_Completion_Date__c = Date.newInstance(2025, 6, 30),
                Budget_Approved__c = 45000
            ),
            new Project__c(
                Name = 'San Diego Pool Deck Resurface',
                Status__c = 'Active',
                Location__c = 'San Diego, CA',
                Project_Type__c = 'Pool/Deck',
                Start_Date__c = Date.newInstance(2025, 3, 1),
                Target_Completion_Date__c = Date.newInstance(2025, 7, 15),
                Budget_Approved__c = 72000
            ),
            new Project__c(
                Name = 'Austin Solar Canopy Retrofit',
                Status__c = 'Active',
                Location__c = 'Austin, TX',
                Project_Type__c = 'Solar',
                Start_Date__c = Date.newInstance(2025, 1, 10),
                Target_Completion_Date__c = Date.newInstance(2025, 9, 30),
                Budget_Approved__c = 320000
            ),
            new Project__c(
                Name = 'Nashville Kitchen',
                Status__c = 'Completed',
                Location__c = 'Nashville, TN',
                Project_Type__c = 'Kitchen',
                Start_Date__c = Date.newInstance(2024, 6, 1),
                Target_Completion_Date__c = Date.newInstance(2024, 10, 30),
                Actual_Completion_Date__c = Date.newInstance(2024, 11, 15),
                Budget_Approved__c = 95000
            ),
            new Project__c(
                Name = 'Boston Office Upgrade',
                Status__c = 'Completed',
                Location__c = 'Boston, MA',
                Project_Type__c = 'Lighting',
                Start_Date__c = Date.newInstance(2024, 4, 1),
                Target_Completion_Date__c = Date.newInstance(2024, 8, 30),
                Actual_Completion_Date__c = Date.newInstance(2024, 8, 20),
                Budget_Approved__c = 28000
            ),
            new Project__c(
                Name = 'Phoenix Retrofit',
                Status__c = 'Completed',
                Location__c = 'Phoenix, AZ',
                Project_Type__c = 'Other',
                Start_Date__c = Date.newInstance(2024, 2, 1),
                Target_Completion_Date__c = Date.newInstance(2024, 6, 30),
                Actual_Completion_Date__c = Date.newInstance(2024, 7, 5),
                Budget_Approved__c = 55000
            )
        };
        if (doInsert) insert projects;
        return projects;
    }

    public static List<Cost__c> createCosts(List<Project__c> projects, Boolean doInsert) {
        Map<String, Id> projectMap = new Map<String, Id>();
        for (Project__c p : projects) {
            projectMap.put(p.Name, p.Id);
        }

        List<Cost__c> costs = new List<Cost__c>{
            new Cost__c(
                Name = 'Concrete + rebar',
                Project__c = projectMap.get('Seattle ADA Ramp & Entry'),
                Category__c = 'Materials',
                Amount__c = 9400,
                Status__c = 'Invoiced',
                Invoice_Date__c = Date.newInstance(2025, 3, 10)
            ),
            new Cost__c(
                Name = 'Steel + mounting hardware',
                Project__c = projectMap.get('Austin Solar Canopy Retrofit'),
                Category__c = 'Materials',
                Amount__c = 48600,
                Status__c = 'Committed',
                Invoice_Date__c = Date.newInstance(2025, 2, 28)
            ),
            new Cost__c(
                Name = 'Electrical permit + inspection',
                Project__c = projectMap.get('Boston Office Upgrade'),
                Category__c = 'Permits & Inspections',
                Amount__c = 950,
                Status__c = 'Paid',
                Invoice_Date__c = Date.newInstance(2024, 4, 15)
            ),
            new Cost__c(
                Name = 'Controls commissioning labor',
                Project__c = projectMap.get('Denver HVAC Modernization'),
                Category__c = 'Commissioning',
                Amount__c = 12400,
                Status__c = 'Estimated',
                Invoice_Date__c = null
            ),
            new Cost__c(
                Name = 'Kitchen hood install',
                Project__c = projectMap.get('Nashville Kitchen'),
                Category__c = 'Equipment',
                Amount__c = 21400,
                Status__c = 'Paid',
                Invoice_Date__c = Date.newInstance(2024, 9, 20)
            ),
            new Cost__c(
                Name = 'HVAC ductwork labor',
                Project__c = projectMap.get('Denver HVAC Modernization'),
                Category__c = 'Labor',
                Amount__c = 34500,
                Status__c = 'Invoiced',
                Invoice_Date__c = Date.newInstance(2025, 4, 5)
            ),
            new Cost__c(
                Name = 'Solar panel procurement',
                Project__c = projectMap.get('Austin Solar Canopy Retrofit'),
                Category__c = 'Materials',
                Amount__c = 125000,
                Status__c = 'Committed',
                PO_Number__c = 'PO-2025-0042'
            ),
            new Cost__c(
                Name = 'Pool deck resurfacing labor',
                Project__c = projectMap.get('San Diego Pool Deck Resurface'),
                Category__c = 'Subcontractor',
                Amount__c = 28750,
                Status__c = 'Estimated'
            )
        };
        if (doInsert) insert costs;
        return costs;
    }

    public static void seedAll() {
        List<Project__c> projects = createProjects(true);
        createCosts(projects, true);
    }
}
