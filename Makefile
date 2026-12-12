CC      ?= cc
PKGS     = gstreamer-1.0 gstreamer-app-1.0 gstreamer-video-1.0
CFLAGS  ?= -O2 -Wall -Wextra
PKG_CFLAGS = $(shell pkg-config --cflags $(PKGS))
PKG_LIBS   = $(shell pkg-config --libs $(PKGS))

all: sheng-camera

sheng-camera: sheng-camera.c
	$(CC) $(CFLAGS) $(PKG_CFLAGS) -o $@ $< $(PKG_LIBS)

clean:
	rm -f sheng-camera

.PHONY: all clean
