// main.c
#include "version.h"
#include <stdio.h>
#include "utils.h"

int main() {
	printf("Build commit: %s \n", BUILD_COMMIT);
	printf("Build time: %s\n", BUILD_TIME);
	printf("Hello, World!\n");
	printf("Welcome to our humble spaceship\n");
	greet();
	return 0;
}
