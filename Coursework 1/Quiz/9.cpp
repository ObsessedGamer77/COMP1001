#include<iostream>
using namespace std;

int main() {
    float X[4] = {100000000.0f, 1.0f, -100000000.0f, 10.0f};

    float a = 0.0f;
    float b = 0.0f;

    for (int j = 0; j < 4; j++)
        a += X[j];

    for (int j = 3; j >= 0; j--)
        b += X[j];

    if (fabs(a - b) / fabs(b) < 0.000001f)
        printf("Equal");
    else
        printf("Not Equal");
}