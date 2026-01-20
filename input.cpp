#include <iostream>
#include <vector>
#include <string>

using namespace std;

int main()
{
    cout << "Multiplication table for 5:" << endl;
    for (int i = 1; i <= 10; i++)
    {
        cout << "5 × " << i << " = " << 5 * i << endl;
    }

    cout << endl;

    int number;
    int sum = 0;
    int count = 0;

    cout << "Enter numbers (0 to finish):" << endl;
    while (true)
    {
        cout << "Number " << (count + 1) << ": ";
        cin >> number;

        if (number == 0)
        {
            break;
        }

        sum += number;
        count++;
    }

    cout << "Sum of entered numbers: " << sum << endl;
    if (count > 0)
    {
        cout << "Average: " << (double)sum / count << endl;
    }

    cout << endl;

    cout << "=== IF STATEMENT ===" << endl;
    int age;
    cout << "Enter your age: ";
    cin >> age;

    if (age < 0)
    {
        cout << "Age cannot be negative!" << endl;
    }
    else if (age < 18)
    {
        cout << "You are a minor" << endl;
    }
    else if (age < 60)
    {
        cout << "You are an adult" << endl;
    }
    else
    {
        cout << "You are a senior" << endl;
    }

    cout << endl;

    cout << "=== NESTED LOOPS ===" << endl;
    int rows;
    cout << "Enter number of rows for the triangle: ";
    cin >> rows;

    for (int i = 1; i <= rows; i++)
    {
        for (int j = 1; j <= i; j++)
        {
            cout << "* ";
        }
        cout << endl;
    }

    cout << endl;
    cout << "=== PRIME NUMBER CHECK ===" << endl;
    int num;
    bool isPrime = true;

    cout << "Enter a number to check: ";
    cin >> num;

    if (num <= 1)
    {
        isPrime = false;
    }
    else
    {
        for (int i = 2; i * i <= num; i++)
        {
            if (num % i == 0)
            {
                isPrime = false;
                break;
            }
        }
    }

    if (isPrime)
    {
        cout << num << " is a prime number" << endl;
    }
    else
    {
        cout << num << " is not a prime number" << endl;
    }

    cout << endl
         << "Program completed!" << endl;

    return 0;
}