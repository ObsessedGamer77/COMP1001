#include <iostream>
using namespace std;


int main() [
    int i;
    long long int A[1024][1024];
    
    for (i=0; i<1024; i++) {
        for (j=0; j<1024; j++) {
            A[i][j] = i + j;
        }
    }
]