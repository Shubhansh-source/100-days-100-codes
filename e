#include <stdio.h>

int main()
{
    float budget, amount;
    float total = 0, remaining;
    float categoryTotal[5] = {0, 0, 0, 0, 0};

    char *category[5] = {
        "Food",
        "Travel",
        "Books",
        "Entertainment",
        "Others"
    };

    int choice, n, i, highest = 0;

    // Input monthly budget
    printf("===== PERSONAL EXPENSE TRACKER =====\n");

    printf("Enter your monthly budget: Rs. ");
    scanf("%f", &budget);

    // Input number of expenses
    printf("\nEnter the number of expenses: ");
    scanf("%d", &n);

    // Record expenses
    for (i = 0; i < n; i++)
    {
        printf("\n--- Expense %d ---\n", i + 1);

        printf("Select Category:\n");
        printf("1. Food\n");
        printf("2. Travel\n");
        printf("3. Books\n");
        printf("4. Entertainment\n");
        printf("5. Others\n");

        printf("Enter your choice: ");
        scanf("%d", &choice);

        if (choice < 1 || choice > 5)
        {
            printf("Invalid category! Try again.\n");
            i--;
            continue;
        }

        printf("Enter expense amount: Rs. ");
        scanf("%f", &amount);

        if (amount < 0)
        {
            printf("Invalid amount! Try again.\n");
            i--;
            continue;
        }

        categoryTotal[choice - 1] += amount;
        total += amount;
    }

    // Calculate remaining budget
    remaining = budget - total;

    // Find highest expenditure category
    for (i = 1; i < 5; i++)
    {
        if (categoryTotal[i] > categoryTotal[highest])
        {
            highest = i;
        }
    }

    // Display expense summary
    printf("\n========== EXPENSE SUMMARY ==========\n");

    printf("Monthly Budget       : Rs. %.2f\n", budget);
    printf("Total Spending       : Rs. %.2f\n", total);

    printf("\nCategory-wise Expenses:\n");

    for (i = 0; i < 5; i++)
    {
        printf("%-18s : Rs. %.2f\n",
               category[i], categoryTotal[i]);
    }

    printf("\nHighest Spending Category: %s\n",
           category[highest]);

    // Display budget status
    printf("\n========== BUDGET STATUS ==========\n");

    if (total > budget)
    {
        printf("WARNING! Budget Exceeded!\n");
        printf("Extra Spending : Rs. %.2f\n", total - budget);
    }
    else
    {
        printf("Budget is Under Control!\n");
        printf("Remaining Budget: Rs. %.2f\n", remaining);
    }

    printf("\nThank you for using Personal Expense Tracker!\n");

    return 0;
}
