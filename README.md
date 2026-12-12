# sheng-camera

On-demand bridge between libcamera and `v4l2loopback` for the Xiaomi Pad 6S Pro (sheng).

The daemon publishes two ordinary V4L2 devices:

- `/dev/video40` — Sheng Front (`ov32d40`)
- `/dev/video41` — Sheng Rear Main (`s5kjn1-sheng`)

The sensor is started only while an application has the device open, and stopped when the last reader goes away. The camera portal keeps using libcamera directly; the loopback devices are for applications that open `/dev/video*`.

Files:

- `sheng-camera.c` — the bridge (adapted from marble-device-support, MIT)
- `udev/72-sheng-camera.rules` — load `v4l2loopback` and start one bridge per device
- `systemd/sheng-camera@.service` — per-device service template
- `modprobe/sheng-camera.conf` — loopback devices and labels
- `wireplumber/50-sheng-camera.conf` — keep the loopback outputs out of PipeWire

Requires `libcamera-gstreamer`, the GStreamer base/good plugins and the `v4l2loopback` kernel module. The sensor helper for `s5kjn1-sheng` lives in the libcamera package shipped by sheng-fedora-packages.

## Build

```sh
make
```
