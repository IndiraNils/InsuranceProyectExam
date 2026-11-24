public with sharing class AccountTriggerHandler {
    public static void handleBeforeInsert(List<Account> newAccounts) {
        for (Account acc : newAccounts) {
                if (acc.Description.isBlank()){
                acc.Description = 'New Customer';
            }
        }            
    }

    public static void handleBeforeUpdate(List<Account> newAccounts,Map<Id, Account> oldMap) {
        for (Account acc : newAccounts){
            Account oldAcc = oldMap.get(acc.Id);
            if (acc.Description!= oldAcc.Description){
                System.debug('Cambio el valor de descripcion');
            }
        }
    }

}