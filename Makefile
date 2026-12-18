CFLAGS=-std=gnu99 -Wall -O2 -ggdb

chavrprog: ch341a.c main.c chavrprog.c config.c  ihex_copy.c ihex_parse.c ihex_record.c
	gcc $(CFLAGS) $^ -o $@ -lusb-1.0

clean:
	rm *.o chavrprog -f

.PHONY: clean
