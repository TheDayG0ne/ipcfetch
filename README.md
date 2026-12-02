# ipcfetch

OpenIPC system information fetcher. It combines a **neofetch-style** info
block with the **OpenIPC logo** and data from the **ipctool** binary, and it is
universal across **ARM** camera SoCs and the **x86** OpenIPC-x86 target.

The tool needs no architecture-specific code of its own: `ipctool` dispatches to
the ARM camera HAL reports or to the native x86 survey, and both produce the same
top-level YAML map (`chip`, `board`, `ram`, `firmware`, `usb`, ...).

## Install

```sh
install -m 0755 ipcfetch /usr/bin/ipcfetch
install -d -m 0755 /usr/share/openipc/ipcfetch
install -m 0644 logo/openipc.ascii /usr/share/openipc/ipcfetch/openipc.ascii
```

## Usage

```sh
ipcfetch
neofetch
```

Environment:

| Variable | Default | Purpose |
|---|---|---|
| `IPCTOOL` | `/usr/bin/ipctool` | ipctool binary used as the data source |
| `IPCFETCH_LOGO` | `/usr/share/openipc/ipcfetch/openipc.ascii` | ASCII logo file |
| `IPCFETCH_TMP` | `/tmp` | scratch directory for the report |

## Tests

```sh
sh tests/test_ipcfetch.sh
```
