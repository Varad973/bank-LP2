# Bank Account Manager — Salesforce LP2

A Salesforce project built with **Apex** and **Visualforce** that performs full **CRUD operations** on a custom `Bank_Account__c` object.

---

## 📁 Project Structure

```
bank-LP2/
└── force-app/
    └── main/
        └── default/
            ├── classes/
            │   ├── BankAccountController.cls           ← Apex controller (CRUD logic)
            │   └── BankAccountController.cls-meta.xml
            └── pages/
                ├── BankAccountPage.page                ← Visualforce UI page
                └── BankAccountPage.page-meta.xml
```

---

## 🏗️ Custom Object Setup

**Object:** `Bank_Account__c`

| Field Label     | API Name              | Type  | Length |
|-----------------|-----------------------|-------|--------|
| Account Holder  | `Name` (standard)     | Text  | —      |
| Account No      | `Account_No__c`       | Text  | 20     |
| Email           | `Email__c`            | Email | —      |
| Date of Opening | `Date_of_Opening__c`  | Date  | —      |
| Branch          | `Branch__c`           | Text  | 50     |

---

## ⚙️ What It Does

| Operation | How |
|-----------|-----|
| **Create** | Fill form → click Create |
| **Read**   | Table auto-loads all accounts on page open |
| **Update** | Enter Account No + new values → click Update |
| **Delete** | Enter Account No → click Delete |

---

## 🚀 How to Run

1. Open your Salesforce Developer Org
2. Go to **Setup → Object Manager** → create `Bank_Account__c` with the fields above
3. Open **Developer Console**
4. Create `BankAccountController` Apex class → paste `BankAccountController.cls`
5. Create `BankAccountPage` Visualforce page → paste `BankAccountPage.page`
6. Preview at: `/apex/BankAccountPage`

---

## 🛠️ Tech Stack

- Salesforce Apex (API v66)
- Visualforce
- SOQL
- DML (insert, update, delete)

---

## 📝 Key Fix Note

> Avoid using `list` as a variable name in Apex — it is a **reserved keyword**.  
> Use `accList` or any other name instead.

---

## 👤 Author

LP2 Practical — Bank Account CRUD using Salesforce Apex + Visualforce
