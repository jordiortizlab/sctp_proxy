# SCTP <-> SCTP proxy (based on Michael Tuexen's proxy.c).
#
# Portable: bmake and GNU make.
#
#   make          release build -> ./proxy
#   make debug    debug build   -> ./proxy
#   make run ARGS="-i 2048 -o 1024 -L 127.0.0.1:5001 -X 127.0.0.1 -S 127.0.0.1:6001"
#   make clean
#
# FreeBSD: SCTP lives in libc -> `make` is enough.
# Linux:   needs lksctp-tools-devel (libsctp is detected here).

CC		?= cc
TARGET		?= proxy
DEBUG_CFLAGS	?= -g -O0 -Wall -Wextra
RELEASE_CFLAGS	?= -O2 -Wall -Wextra
CFLAGS		= $(RELEASE_CFLAGS) # bmake predefines CFLAGS; command-line still overrides

SCTP_LDFLAGS	!= ldconfig -p 2>/dev/null | grep -q libsctp && echo -lsctp || true

LDFLAGS		+= -L/usr/local/lib -pthread $(SCTP_LDFLAGS)

.PHONY: all release debug run clean

all: release

release:
	$(CC) $(CFLAGS) -o $(TARGET) proxy.c $(LDFLAGS)

debug:
	$(CC) $(DEBUG_CFLAGS) -o $(TARGET) proxy.c $(LDFLAGS)

run: $(TARGET)
	./$(TARGET) $(ARGS)

clean:
	rm -f $(TARGET) *.o
