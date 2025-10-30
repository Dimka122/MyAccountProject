public with sharing class AccountController {
    
    @AuraEnabled(cacheable=true)
    public static String getAccountsAsJson() {
        try {
            List<Account> accounts = [
                SELECT Id, Name, Industry, Phone, Type, Website, 
                       BillingCity, BillingCountry, CreatedDate
                FROM Account 
                ORDER BY Name 
                LIMIT 100
            ];
            
            return JSON.serialize(accounts);
            
        } catch (Exception e) {
            System.debug('Error: ' + e.getMessage());
            
            Map<String, Object> errorResponse = new Map<String, Object>{
                'error' => true,
                'message' => 'Failed to retrieve accounts: ' + e.getMessage(),
                'accounts' => new List<Account>()
            };
            
            return JSON.serialize(errorResponse);
        }
    }
}