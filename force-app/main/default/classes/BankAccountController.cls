public class BankAccountController {
    public String accountNo     { get; set; }
    public String holderName    { get; set; }
    public String email         { get; set; }
    public Date   dateOfOpening { get; set; }
    public String branch        { get; set; }
    public List<Bank_Account__c> accounts { get; set; }
    public String message { get; set; }

    public BankAccountController() {
        loadAccounts();
    }

    private void loadAccounts() {
        accounts = [SELECT Account_No__c, Name, Email__c,
                           Date_of_Opening__c, Branch__c
                    FROM Bank_Account__c ORDER BY Name];
    }

    // CREATE
    public void createAccount() {
        Bank_Account__c acc = new Bank_Account__c();
        acc.Account_No__c      = accountNo;
        acc.Name               = holderName;
        acc.Email__c           = email;
        acc.Date_of_Opening__c = dateOfOpening;
        acc.Branch__c          = branch;
        insert acc;
        message = 'Created: ' + holderName;
        loadAccounts();
    }

    // DELETE by Account No
    public void deleteAccount() {
        List<Bank_Account__c> accList = [SELECT Id FROM Bank_Account__c
                                         WHERE Account_No__c = :accountNo];
        if (!accList.isEmpty()) {
            delete accList[0];
            message = 'Deleted: ' + accountNo;
        } else {
            message = 'Not found: ' + accountNo;
        }
        loadAccounts();
    }

    // UPDATE by Account No
    public void updateAccount() {
        List<Bank_Account__c> accList = [SELECT Id FROM Bank_Account__c
                                         WHERE Account_No__c = :accountNo];
        if (!accList.isEmpty()) {
            Bank_Account__c acc = accList[0];
            acc.Name               = holderName;
            acc.Email__c           = email;
            acc.Date_of_Opening__c = dateOfOpening;
            acc.Branch__c          = branch;
            update acc;
            message = 'Updated: ' + holderName;
        } else {
            message = 'Not found: ' + accountNo;
        }
        loadAccounts();
    }
}
