#include "array_addition.h"

float  X1[M2], X2[M2], Y1[M2], test2[M2];

void initialization_Add() {

	float e = 0.1234f, p = 0.7264f, r = 0.11f;

	for (unsigned int j = 0; j != M2; j++) {
		Y1[j] = 0.0;
		test2[j] = 0.0;
		X1[j] = (j % 7) + r;
		X2[j] = (j % 13) + e;
	}
}

unsigned short int Add_default() {

	for (int j = 0; j < M2; j++) {
		Y1[j] = X1[j] + X2[j];
	}

	return 0;
}

unsigned short int Add_SSE() {

	__m128 num0;// , num1, num2;//, num3, num4, num5, num6;

	for (int i = 0; i < M2; i += 4) {
		num0 = _mm_add_ps(_mm_loadu_ps(&X1[i]), _mm_loadu_ps(&X2[i]));
		_mm_storeu_ps(&Y1[i], num0);
	}
	
	return 0;
}

unsigned short int Add_AVX() {

	//__m256  ymm0, ymm1, ymm2, ymm3, ymm4;

	//write your code here


	return 0;
}

unsigned short int Compare_Add() {

	for (int j = 0; j < M2; j++) {
		test2[j] = X1[j] + X2[j];
	}

	for (int j = 0; j < M2; j++)
		if (equal(Y1[j], test2[j]) == 1) {
			//printf("\n j=%d\n", j);
			return 1;
		}

	return 0;
}