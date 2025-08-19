CC = gcc
CFLAGS = -Wall
OBJ = main.o utils.o

app: $(OBJ)
	$(CC) $(CFLAGS) -o app $(OBJ)

main.o: main.c utils.h
	$(CC) $(CFLAGS) -c main.c
	gcc -o app main.o
	gcc -c main.c

utils.o: utils.c utils.h
	$(CC) $(CFLAGS) -c utils.c

clean:
	rm -f *.o app
