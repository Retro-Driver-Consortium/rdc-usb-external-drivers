# rdc-usb-external-drivers

The device makers' own USB drivers for old versions of Windows (98 SE, ME,
2000, XP, Vista and 7, and for Realtek's USB Ethernet chips also 8 and 8.1),
collected in one place and carried, unmodified, by the rdc-usb release
download. These are the makers' own drivers (and, for Xbox 360 pads, a
well-known independent author's), exactly as they released them, except
`ethernet/rtl8157/`: Realtek's INFs with six commented-out lines enabled
(see its section). They are not ours to license: see
[NOTICE.md](NOTICE.md) for who owns each one and where it came from.

This collection originally came from
[usb-wdm-nonfree](https://github.com/yeokm1/usb-wdm-nonfree), whose
`non-free` folder it carries.

## What works on which Windows

"Yes" means a driver for that system is in this repository. Find your
device's chip in Device Manager (Properties, Details, Hardware Ids) or on
the box; the brand on the dongle often differs from the chip inside.

| Device | Chip / model | 98 SE | ME | 2000 | XP | XP x64 | Vista | 7 |
|---|---|---|---|---|---|---|---|---|
| USB storage (Bulk-Only) on Windows 98 SE | NUSB 3.3's storage files (Microsoft's, from Windows Millennium) | Yes | - | - | - | - | - | - |
| USB 2.0 Ethernet adapter | ASIX AX88772, AX88772A | Yes | Yes | Yes | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB 2.0 Ethernet adapter | ASIX AX88772B, AX88772C | - | - | Yes | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB 2.0 Gigabit Ethernet adapter | ASIX AX88178 | Yes | Yes | Yes | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB 2.0 Ethernet adapter | ASIX AX88172 | Yes | Yes | Yes | Yes | - | - | - |
| USB 2.0 Ethernet adapter | ASIX AX88172A | - | - | Yes | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB 3.0 Gigabit Ethernet adapter | ASIX AX88179, AX88178A | - | - | - | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB Ethernet adapter (most USB-C dongles) | Realtek RTL8152, RTL8153 (on 7 also RTL8156) | - | - | - | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB 5 and 10 Gigabit Ethernet adapter | Realtek RTL8157, RTL8159 | - | - | - | - | - | - | Yes (32/64-bit), Realtek's INF changed here, unsigned |
| USB 1.1 Ethernet adapter | Realtek RTL8150 | Yes | Yes | Yes | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit), Vista's driver, not listed by Realtek for 7 |
| USB 2.0 Ethernet adapter | MosChip (now ASIX) MCS7830, MCS7832, MCS7730 | Yes | Yes | Yes | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB 1.1 Ethernet adapter | Davicom DM9601 | Yes | Yes | Yes | Yes | - | - | - |
| USB 2.0 Ethernet adapter | Davicom DM9620, DM9621, DM9621A | Yes | Yes | Yes | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB Ethernet adapter | Davicom DM9622 | Yes | Yes | Yes | - | - | Yes (32/64-bit) | - |
| USB Wi-Fi adapter, 802.11b/g | Realtek RTL8187L | Yes | Yes | Yes | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB Wi-Fi adapter, 802.11b/g | Realtek RTL8187B | - | - | - | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit), newer than 7's own |
| USB Wi-Fi adapter, 802.11n | Realtek RTL8188SU, RTL8191SU, RTL8192SU | - | - | Yes | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB Wi-Fi adapter, 802.11n | Realtek RTL8188CU, RTL8192CU, RTL8192DU, RTL8723AU | - | - | - | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB Wi-Fi adapter, 802.11n and 802.11ac | Realtek RTL8188EU, RTL8188FU, RTL8192EU, RTL8723BU, RTL8723DU, RTL8188GU (RTL8710BU), RTL8811AU, RTL8821AU, RTL8812AU, RTL8814AU, RTL8811CU, RTL8821CU, RTL8812BU, RTL8822BU | - | - | - | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB Wi-Fi adapter, 802.11n | Atheros AR9271 | - | - | - | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB Wi-Fi adapter, 802.11n | Atheros AR9170 | - | - | Yes | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB Wi-Fi adapter, 802.11n | Linksys AE1200 and AE2500 only (Broadcom) | - | - | - | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB serial adapter | FTDI FT232R, FT232BM, FT245R/BM, FT8U232AM | Yes | Yes | Yes | - | - | - | - |
| USB serial adapter, dual port | FTDI FT2232D | Yes | Yes | Yes (FT2232, FT4232H) | - | - | - | - |
| USB serial adapter (cheap Arduino clones) | WCH CH340, CH341 | Yes | Yes | Yes | Yes | - | - | - |
| Xbox 360 wired controller | Microsoft and 24 Logitech, Saitek, Mad Catz and HORI pads (list below) | Yes | Yes | Yes | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| Xbox 360 Wireless Gaming Receiver | Microsoft receiver | - | - | Yes | Yes | Yes | Yes (32/64-bit) | Yes (32/64-bit) |
| USB audio and MIDI interface | TASCAM US-122 (not the US-122L or US-122MKII) | Yes | Yes | - | - | - | - | - |
| USB smart card reader | any reader of the USB CCID class (Microsoft's class driver) | - | - | Yes | Yes | - | built in | built in |

Windows 8 and 8.1 (32/64-bit): only Realtek's USB Ethernet drivers are
here for them, for the RTL8152, RTL8153, RTL8155 and RTL8156
(`ethernet/rtl815x/w8/`) and, with Realtek's INF changed, the RTL8157 and
RTL8159 (`ethernet/rtl8157/w8/`). Nothing else in this repository is for 8
or 8.1.

## Folder layout and file names

Drivers are in `<type>/<driver>/<system>/`. The last folder names the
Windows it is for: `w98se-me` is 98 SE and ME, `w2k` is 2000, `wxp` is XP,
`wxpvis` is XP and Vista, `w7` is 7, `w8` is 8 and 8.1, and `64` at the end
means 64-bit. A folder named for two systems with a dash between them,
such as `w2k-xp` or `w98se-vista`, serves a range of systems. Each
driver's section below lists them exactly.

File names are kept as each vendor shipped them. Don't rename them: the
drivers' INF files refer to them by name.

Every driver here needs a USB host controller driver underneath it: the
system's own, or another the user has installed.

## How to install

Plug the device in, and when Windows asks for a driver (or in Device
Manager: the device, Update Driver), point it at the folder for your
system, listed in that device's section below. Each folder is a complete
driver; keep its files together and don't rename them.

## `ethernet/` - USB Ethernet

ASIX's drivers for USB 2.0 Ethernet adapters built on the AX88772 family,
and for USB 3.0 Gigabit adapters built on the AX88179 and AX88178A, one
folder per system, each as ASIX released it:

| Folder | Systems | Driver | Chips |
|---|---|---|---|
| `ax88772/w98se-me/` | Windows 98 SE and ME | `AX88772.SYS` 3.0.3.12 (2004-04-08) | AX88772, AX88772A |
| `ax88772/w2k-xp/` | Windows 2000 and XP, 32-bit | `ax88772.sys` 3.4.3.38 (2010-08-04) | AX88772, AX88772A, AX88760 |
| `ax88772/wxp64/` | Windows XP x64 | `ax88772.sys` 3.6.3.18 (2007-09-21) | AX88772, AX88772A |
| `ax88772/wvista/` | Windows Vista, 32-bit | `ax88772.sys` 3.8.3.22 (2009-10-02) | AX88772, AX88772A, AX88760 |
| `ax88772/wvista64/` | Windows Vista, 64-bit | `ax88772.sys` 3.10.3.14 (2008-11-18) | AX88772, AX88772A |
| `ax88772/w7/` | Windows 7, 32-bit | `ax88772.sys` 3.12.3.2 (2009-06-10) | AX88772, AX88772A, AX88760 |
| `ax88772/w7_64/` | Windows 7, 64-bit | `ax88772.sys` 3.14.3.2 (2009-06-10) | AX88772, AX88772A, AX88760 |
| `ax88179/wxpvis/` | Windows XP and Vista, 32-bit | `ax88179_178a.sys` 1.4.2.0 (2013-05-24) | AX88179, AX88178A |
| `ax88179/wxpvis64/` | Windows XP and Vista, 64-bit | `ax88179_178a.sys` 1.6.2.0 (2013-05-24) | AX88179, AX88178A |
| `ax88179/w7/` | Windows 7, 32-bit | `AX88179_178a.sys` 1.12.11.0 (2018-01-19) | AX88179, AX88178A |
| `ax88179/w7_64/` | Windows 7, 64-bit | `AX88179_178a.sys` 1.14.11.0 (2018-01-19) | AX88179, AX88178A |

Where a folder has a `WdfCoInstaller` DLL, its driver needs Microsoft's
KMDF and the INF installs it from that DLL. Keep the folder's files
together.

ASIX's other USB 2.0 chips, one folder per system, each as ASIX released
it:

| Folder | Systems | Driver | Chips (VID:PID) |
|---|---|---|---|
| `ax88772b/w2k-xp/` | Windows 2000 and XP, 32-bit | `ax88772b.sys` 5.4.3.0 (2010-05-21) | AX88772B (`0B95:772B`) |
| `ax88772b/wxp64/` | Windows XP x64 | `ax88772b.sys` 5.6.3.0 (2010-05-21) | AX88772B |
| `ax88772b/wvista/` | Windows Vista, 32-bit | `ax88772b.sys` 5.8.2.0 (2010-05-21) | AX88772B |
| `ax88772b/wvista64/` | Windows Vista, 64-bit | `ax88772b.sys` 5.10.2.0 (2010-05-21) | AX88772B |
| `ax88772b/w7/` | Windows 7, 32-bit | `ax88772b.sys` 5.12.12.0 (2015-05-14) | AX88772B and AX88772C, D-Link `2001:1A02` |
| `ax88772b/w7_64/` | Windows 7, 64-bit | `ax88772b.sys` 5.14.12.0 (2015-05-14) | as `w7/` |
| `ax88178/w98se-me/` | Windows 98 SE and ME | `ax88178.sys` 1.0.3.46 (2005-01-18) | AX88178 (`0B95:1780`) |
| `ax88178/w2k-xp/` | Windows 2000 and XP, 32-bit | `ax88178.sys` 1.4.3.64 (2010-11-24) | AX88178 |
| `ax88178/wxp64/` | Windows XP x64 | `ax88178.sys` 1.6.3.64 (2010-11-24) | AX88178 |
| `ax88178/wvista/` | Windows Vista, 32-bit | `ax88178.sys` 1.8.3.14 (2010-11-24) | AX88178 |
| `ax88178/wvista64/` | Windows Vista, 64-bit | `ax88178.sys` 1.10.3.14 (2010-11-24) | AX88178 |
| `ax88178/w7/` | Windows 7, 32-bit | `ax88178.sys` 1.12.6.0 (2013-07-12) | AX88178 |
| `ax88178/w7_64/` | Windows 7, 64-bit | `ax88178.sys` 1.14.6.0 (2013-07-12) | AX88178 |
| `ax88172/w98se-me/` | Windows 98 SE and ME | `ax88172.sys` 1.0.0.11 (2003-07-04) | AX88172 (`0B95:1720`) |
| `ax88172/w2k/` | Windows 2000 | `ax88172.sys` 2.3.0.2 (2003-07-02) | AX88172 |
| `ax88172/wxp/` | Windows XP, 32-bit | `AX88172.SYS` 2.0.0.5 (2003-05-22) | AX88172 |
| `ax88172a/w2k-xp/` | Windows 2000 and XP, 32-bit | `AX88172A.sys` 1.4.0.6 (2010-06-02) | AX88172A (`0B95:172A`) |
| `ax88172a/wxp64/` | Windows XP x64 | `AX88172A.sys` 1.6.0.6 (2010-06-02) | AX88172A |
| `ax88172a/wvista/` | Windows Vista, 32-bit | `AX88172A.sys` 1.8.0.5 (2010-06-02) | AX88172A |
| `ax88172a/wvista64/` | Windows Vista, 64-bit | `AX88172A.sys` 1.10.0.5 (2010-06-02) | AX88172A |
| `ax88172a/w7/` | Windows 7, 32-bit | `AX88172A.sys` 1.12.0.2 (2010-06-02) | AX88172A |
| `ax88172a/w7_64/` | Windows 7, 64-bit | `AX88172A.sys` 1.14.0.2 (2010-06-02) | AX88172A |

Realtek's drivers for its USB Ethernet controllers, one folder per system,
each Realtek's whole "Auto Installation Program" as released, with its
32-bit and 64-bit drivers together:

| Folder | Systems | Driver | INFs |
|---|---|---|---|
| `rtl815x/wxp/` | Windows XP, 32- and 64-bit | 5.23 (`DriverVer` 2018-01-23) | `WINXP\32\rtuxp.INF`, `WINXP\64\rtuxp.INF` |
| `rtl815x/wvista/` | Windows Vista, 32- and 64-bit | 6.27 (`DriverVer` 2017-12-12) | `WINVISTA\32\rtux86lh.INF`, `WINVISTA\64\rtux64lh.INF` |
| `rtl815x/w7/` | Windows 7, 32- and 64-bit | 7.61.20 (`DriverVer` 2021-11-02) | `WIN7\32\rtump62x86sta.INF`, `WIN7\64\rtump62x64sta.INF` |
| `rtl815x/w8/` | Windows 8 and 8.1, 32- and 64-bit | 8.68.20 (`DriverVer` 2021-11-02) | `WIN8\32\rtump63x86sta.INF`, `WIN8\64\rtump63x64sta.INF` |

Install by pointing Update Driver on the adapter at the INF's folder, for
example `ethernet\rtl815x\wxp\WINXP\32\`; or run the folder's `setup.exe`,
Realtek's InstallShield setup, which has not been tried here.

### `rtl8157/` - Realtek RTL8157 and RTL8159, Realtek's INFs changed

`rtl8157/` is the one place in this repository where a maker's file is
changed. It holds Realtek's Windows 7 driver 7.61.20 and Windows 8 and 8.1
driver 8.68.20, the same as in `rtl815x/w7/` and `rtl815x/w8/`, with one
change to each INF: six lines that Realtek left commented out are enabled,
by removing the `;` at their start. The driver files, the property-page
DLLs and the catalogs are Realtek's, unchanged.

| Folder | Systems | Driver | INFs |
|---|---|---|---|
| `rtl8157/w7/` | Windows 7, 32- and 64-bit | 7.61.20 (`DriverVer` 2021-11-02), INF changed | `WIN7\32\rtump62x86sta.INF`, `WIN7\64\rtump62x64sta.INF` |
| `rtl8157/w8/` | Windows 8 and 8.1, 32- and 64-bit | 8.68.20 (`DriverVer` 2021-11-02), INF changed | `WIN8\32\rtump63x86sta.INF`, `WIN8\64\rtump63x64sta.INF` |

The lines enabled, in each INF (the 32-bit INFs say `x86` for `x64`):

```
%RTL8157X.DeviceDesc% = RTL8157Xx64.ndi,USB\VID_0BDA&PID_8157
%RTL8157X.DeviceDesc% = RTL8157Xx64.ndi,USB\VID_0BDA&PID_8057
%RTL8157X.DeviceDesc% = RTL8157Xx64.ndi,USB\VID_0BDA&PID_A157
%RTL815X.DeviceDesc% = RTL815Xx64.ndi,USB\VID_0BDA&PID_815A
%RTL815X.DeviceDesc% = RTL815Xx64.ndi,USB\VID_0BDA&PID_805A
%RTL815X.DeviceDesc% = RTL815Xx64.ndi,USB\VID_0BDA&PID_A15A
```

The first three are the RTL8157 (USB 5 Gigabit), named "Realtek(R) USB
5GbE Family Controller". The last three are the RTL8159 (USB 10 Gigabit),
whose install section carries only Realtek's common settings, none for the
chip itself, and whose name is the generic "Realtek(R) USB Ethernet
Controller". They are enabled at the repository owner's choice. Nobody has
reported the RTL8159 lines working with these packages.

The change follows the method published at
<https://board.eclipse.cx/viewtopic.php?t=929>, "Realtek RTL8157 USB 5GbE
Ethernet on Windows 7/8" (K4sum1, 2025-12-20), which enables the RTL8157
lines. Its author reports an RTL8157 in use on their main PC for over a
month; the post does not say which Windows, and it names the 32-bit folders
as not tried. The RTL8159 lines were not tried there. The author later
reported stop errors with the RTL8157 on one family of USB controllers and
two faulty adapters out of four. Nobody in this project has run these
drivers on any adapter.

The changed INF no longer matches Realtek's catalog, so the package is
unsigned. Install it by hand: Update Driver on the adapter, "Have Disk",
and point it at the INF's folder. Windows warns that it cannot verify the
driver's publisher.

- 7, 32-bit: accept the warning to install.
- 7, 64-bit: accept the warning. Windows also checks the driver file's own
  signature when it loads it; if it refuses to start the driver, start
  Windows with driver signature enforcement turned off (F8, "Disable
  Driver Signature Enforcement") or in test-signing mode.
- 8 and 8.1: the thread says that on Windows 8 the driver installs only
  after a restart in "Disable driver signature enforcement" mode (Advanced
  startup, Startup Settings).

Use these only for an RTL8157 or RTL8159 adapter. For every other chip the
unchanged, signed drivers in `rtl815x/` serve the same IDs.

### `mcs7830/` - MosChip MCS7830, MCS7832, MCS7730

The MosChip line is now ASIX's. These are the drivers ASIX offered for it,
one folder per system, each as released:

| Folder | Systems | Driver |
|---|---|---|
| `mcs7830/w98se-xp/` | Windows 98 SE, ME, 2000 and XP, 32-bit | `DriverVer` 1.49.0.0 (2012-05-25). One INF, `netmosu.inf`. It installs `MOSMAC98.SYS` on 98 SE and ME and `mosumac.sys` on 2000 and XP |
| `mcs7830/wxp64/` | Windows XP x64 | `USBMAC64.sys` 1.49.0.0 (2012-05-25) |
| `mcs7830/wvista/` | Windows Vista, 32-bit | `mosumac.sys`, `DriverVer` 1.0.0.18 (2011-08-09), KMDF 1.9 |
| `mcs7830/wvista64/` | Windows Vista, 64-bit | `USBMAC64.sys`, `DriverVer` 1.0.0.18 (2011-08-09), KMDF 1.9 |
| `mcs7830/w7/` | Windows 7, 32-bit | `mosumac.sys`, `DriverVer` 1.0.0.17 (2010-06-01) |
| `mcs7830/w7_64/` | Windows 7, 64-bit | `USBMAC64.sys`, `DriverVer` 1.0.0.17 (2010-06-01) |

Every INF matches `9710:7830` (MCS7830), `9710:7832` (MCS7832) and
`9710:7730` (MCS7730). Install by pointing Update Driver at the folder.

### `dm96xx/` - Davicom DM9601 and DM962x

Davicom's drivers, as released, except `wxp-7/` (below):

| Folder | Systems | Driver | VID:PIDs |
|---|---|---|---|
| `dm96xx/w98se-2k/` | Windows 98 SE, ME and 2000 | `DM9USB.sys` 5.0.1.0 (2012-11-21). One INF for all three | `0A46:9601`, `9620`, `9621`, `9622`, `0269`, `1269` |
| `dm96xx/wxp/` | Windows XP, 32-bit | `DM9USB.SYS` 1.90 (2002-03-12) | `0A46:9601` only |
| `dm96xx/wxp-7/Winxp/` | Windows XP, 32-bit | `DM9USB.sys`, `DriverVer` 5.0.2.0709 (2012-07-09), KMDF 1.9 | `0A46:9620`, `9621`, `0267`, `0268`, `0269`, `1267`, `1268`, `1269` |
| `dm96xx/wxp-7/XP_x64/` | Windows XP x64 | as `Winxp/` | as `Winxp/` |
| `dm96xx/wxp-7/Vista_x86/` | Windows Vista, 32-bit | `DM9USB.sys`, `DriverVer` 5.0.2.0406 (2012-04-06), KMDF 1.9 | `0A46:9620`, `9621`, `9622`, `0267`, `0268`, `1267`, `1268`, `1269` |
| `dm96xx/wxp-7/Vista_x64/` | Windows Vista, 64-bit | as `Vista_x86/` | as `Vista_x86/` |
| `dm96xx/wxp-7/Win7_x86/` | Windows 7, 32-bit | `DM9USB.sys`, `DriverVer` 5.0.3.0703 (2012-07-03), KMDF 1.9 | as `Winxp/` |
| `dm96xx/wxp-7/Win7_x64/` | Windows 7, 64-bit | as `Win7_x86/` | as `Winxp/` |
| `dm96xx/wxp-7/Win2k/` | Windows 2000 | `DM9USB.sys`, `DriverVer` 3.0.2.0416 (2010-04-16) | `0A46:9601`, `9620`, `9621`, `9622` |

`0A46:9601` is the DM9601. The others are the DM9620, DM9621, DM9621A and
DM9622 and their variants. On 2000, use `w98se-2k/`; it is newer than
`wxp-7/Win2k/` and matches more IDs. `wxp-7/` comes from Davicom's "DM96xx
Driver V1.0.4.0" installer, unpacked; only its per-system driver folders
are kept, unchanged. Install by pointing Update Driver at the folder for
your system.

Realtek's driver for its older USB 1.1 chip, the RTL8150, is in
`rtl8150/w98se-vista/`, Realtek's whole package 5.126 as released, with
one folder per system (`WIN98\`, `WINME\`, `WIN2000\`, `WINXP\`,
`WINVISTA\32\` and `WINVISTA\64\`). Every INF matches `0BDA:8150` only.
Realtek lists the package for 98 SE to Vista and offers no driver for 7;
its Vista INFs do not exclude 7, so this repository also offers them for 7.
Install by pointing Update Driver at the INF's folder.

## `wifi/` - USB Wi-Fi

The chip makers' drivers for USB Wi-Fi adapters, or a dongle maker's where
the chip maker offers none. Windows 98 SE, ME and 2000 have no Wi-Fi
settings of their own; read "Network name, key and WPA2" below before
choosing a driver for them.

Realtek's drivers, one folder per package. Most hold only the driver
folders of Realtek's "Auto Installation Program", one per system. XP and
later set Wi-Fi with Windows' own settings. `rtl8187/w98se-vista/` is the
exception: Realtek's RTL8187L package for 98 SE to Vista, whole and
unchanged, with its setup program and Wi-Fi utility for 98 SE, ME and 2000.

| Folder | Systems (INF folder) | Driver | Chips |
|---|---|---|---|
| `rtl8187/w98se-vista/` | 98 SE (`RTL8187\Win98\`), ME (`RTL8187\WinME\`), 2000 and XP (`RTL8187\WinXP2K\`), XP x64 (`RTL8187\WinX64\`), Vista 32-bit (`RTL8187\VistaX86\`) and 64-bit (`RTL8187\VistaX64\`). Setup and utility: `Setup.exe` | `rtl8187.sys` 5.1313.0613.2008 | RTL8187L |
| `rtl8187/w7/` | 7, 32-bit (`Win7X86\`) and 64-bit (`Win7X64\`) | `rtl8187.sys` 6.1316.1209.2009 | RTL8187L |
| `rtl8187b/wxp-7/` | XP (`WinXP\`), XP x64 (`WinX64\`), Vista (`VistaX86\`, `VistaX64\`), 7 (`Win7X86\`, `Win7X64\`) | `rtl8187B.sys` 5.1162.0610.2009 | RTL8187B |
| `rtl8192su/w2k-7/` | 2000 (`Win2K\`), then XP to 7 in folders named as above | `rtl8192su.sys` 1084.53.0809.2011 (7: 1086.48.0809.2011) | RTL8188SU, RTL8191SU, RTL8192SU |
| `rtl8192cu/wxp-7/` | XP to 7, folders named as above | `rtwlanu.sys` 1021.3.0912.2012 | RTL8188CU, RTL8192CU, RTL8192DU, RTL8723AU |
| `rtwlanu/wxp-7/` | XP to 7, folders named as above | `rtwlanu_XP.sys`, `rtwlanu_Vista.sys` and `rtwlanu.sys` 1030.25.0701.2017 | RTL8188EU, RTL8188FU, RTL8192EU, RTL8723BU, RTL8723DU, RTL8188GU (RTL8710BU), RTL8811AU, RTL8821AU, RTL8812AU, RTL8814AU, RTL8811CU, RTL8821CU, RTL8812BU, RTL8822BU |
| `rtwlanu17/wxp-7/` | XP to 7, folders named as above | the same files, 1030.17.1101.2016 | most of the same chips, with more brands' dongles |

Where these drivers overlap, the newest wins: use `rtwlanu/` (1030.25) for
the newer chips, `rtl8192cu/` for an RTL8188CU, RTL8192CU, RTL8192DU or
RTL8723AU dongle, and `rtwlanu17/` for a dongle `rtwlanu/` does not list.
Install by pointing Update Driver on the adapter at the INF's folder, for
example `wifi\rtl8187\w98se-vista\RTL8187\Win98\`.

### Atheros (TP-Link's packages)

No USB Wi-Fi download from Atheros itself was found. These are TP-Link's
packages for its own dongles, which carry Atheros's drivers:

| Folder | Systems (INF folder) | Driver | Chips (VID:PID) |
|---|---|---|---|
| `ar9271/wxp-7/` | XP (`Windows XP 32bit\`), XP x64 (`Windows XP 64bit\`), Vista (`Windows Vista 32bit\`, `Windows Vista 64bit\`), 7 (`Windows 7 32bit\`, `Windows 7 64bit\`) | 7.7.0.102 (XP), 8.0.0.84 (Vista), 2.0.0.62 (7) | AR9271 (`0CF3:9271`), and `0CF3:7015` |
| `ar9170/w2k-7/` | 2000 (`Driver Files\Windows 2000\`), XP, XP x64, Vista, 7 (`Driver Files\Windows ...\`) | `arusb_2k.sys` (2000), `arusb_xp.sys` and `arusb_xpx.sys` (XP, XP x64) 3.0.0.165, `arusb_lh.sys` and `arusb_lhx.sys` (Vista) 3.1.0.131, `arusb_win7.sys` and `arusb_win7x.sys` (7) 3.5.0.12 | AR9170 (`0CF3:1002`, `0CF3:9170`) |

Install by pointing Update Driver on the adapter at the INF's folder.

### Linksys AE1200 and AE2500 (Broadcom)

Linksys's drivers for its AE1200 (`13B1:0039`) and AE2500 (`13B1:003A`)
dongles, which use Broadcom chips, as released. They match these two
dongles only.

| Folder | Systems | Driver |
|---|---|---|
| `ae2500/wxp/` | XP, 32- and 64-bit | `AE2500xp.sys` and `AE1200xp.sys` 5.100.68.46 (2011-03-28) |
| `ae2500/wvista/` | Vista, 32- and 64-bit | `AE2500vista.sys` and `AE1200vista.sys` 5.100.243.6 (2011-03-30), KMDF 1.5 co-installers |
| `ae2500/w7/` | 7, 32- and 64-bit | `AE2500w7.sys` and `AE1200w7.sys` 5.100.68.46, KMDF 1.9 co-installers |

Install by pointing Update Driver on the dongle at the folder.

### Network name, key and WPA2

On XP, Windows' own Wireless Zero Configuration sets the network name and
key. WPA2 there needs XP SP2 with Microsoft's WPA2 update, or SP3. Vista
and 7 do it themselves. On 98 SE, ME and 2000, Windows has no Wi-Fi
settings; the maker's utility does it, and WPA or WPA2 works only if that
utility supports it.

What the drivers here offer on 98 SE, ME and 2000:

- RTL8187L (98 SE, ME, 2000): run `wifi\rtl8187\w98se-vista\Setup.exe`.
  It is Realtek's own setup, and it installs Realtek's driver from the
  `RTL8187\` folder beside it and Realtek's Wi-Fi utility, which sets the
  network name and the key. Without the utility, the adapter's own
  properties (Advanced tab) set the network name (SSID) and channel.
- RTL8188SU, RTL8191SU, RTL8192SU (2000): the adapter's own properties
  have no network-name setting, and Realtek's utility is not here.
- AR9170 (2000): TP-Link's utility is in the package (`Setup.exe`); its
  WPA2 support is not stated in what was read.

None of these setup programs has been run here, so no driver here is known
to give WPA2 on 98 SE, ME or 2000. The RTL8187L with Realtek's utility is
the one most likely to.

## `serial/` - USB serial bridges

Vendors' virtual COM port drivers for their USB serial chips, each as the
vendor released it:

| Folder | Systems | Driver | Chips |
|---|---|---|---|
| `ftdi/w98se-me/` | Windows 98 SE and ME | FTDI VCP 1.09.06 (2004-11-25) | FT8U232AM, FT8U245AM, FT232BM, FT245BM, FT232R, FT245R; not FT2232 |
| `ft2232d/w98se-me/` | Windows 98 SE and ME | FTDI VCP 1.0.3 (2004-03-12) | FT2232D only |
| `ftdi/w2k/` | Windows 2000 | FTDI CDM 2.06.00 (2009-10-22), WHQL certified | FT232R and earlier single-port chips, FT2232, FT4232H; not FT232H or FT-X |
| `ch341/w98se-xp/` | Windows 98 SE, ME, 2000 and XP | WCH CH341SER 3.7 (2022-03-02) | CH340G/T/C/N/K/E/B, CH341A/F/T/B/C/U |

Install by pointing the Add New Hardware Wizard, or Update Driver on the
device, at the folder:

- VCP 1.09.06: `FTDIBUS.INF` installs the USB device, and `FTDIPORT.INF`
  then installs its COM port.
- VCP 1.0.3: `FTCUSB.INF` installs each USB interface, and `FTCSER.INF`
  then installs its COM port.
- CDM 2.06.00: `ftdibus.inf` installs the USB device, and `ftdiport.inf`
  then installs its COM port. The 32-bit files are in `i386\`; FTDI's
  64-bit build in `amd64\` is shipped too, as FTDI laid the package out.
- CH341SER 3.7: `CH341SER.INF` installs the device as a COM port on every
  system. Point Windows at the folder itself.

## `hid/` - Xbox 360 controllers

Masahiko Morii's unofficial drivers for Xbox 360 controllers, which make a
pad a DirectInput game controller with force feedback, in his final
builds: `x360c/` for wired pads (2010-05-04) and `x360wc/` for the Xbox
360 Wireless Gaming Receiver (2010-03-21). One folder per build, each
Morii's English zip, unmodified. They come from a mirror of Morii's site
that he sanctioned in writing; NOTICE.md records why and quotes his
permission.

| Folder | Systems | Morii's file |
|---|---|---|
| `x360c/w98se-me/` | Windows 98 SE and ME | `x360c.w98.x86.en.zip` |
| `x360c/w2k/` | Windows 2000 SP4 | `x360c.w2k.x86.en.zip` |
| `x360c/wxp/` | Windows XP SP3, 32-bit | `x360c.wxp.x86.en.zip` |
| `x360c/wxp64/` | Windows XP Professional x64 Edition | `x360c.wnet.x64.en.zip` |
| `x360c/wvista/` | Windows Vista SP2, 32-bit | `x360c.wlh.x86.en.zip` |
| `x360c/wvista64/` | Windows Vista SP2, 64-bit | `x360c.wlh.x64.en.zip` |
| `x360c/w7/` | Windows 7, 32-bit | `x360c.win7.x86.en.zip` |
| `x360c/w7_64/` | Windows 7, 64-bit | `x360c.win7.x64.en.zip` |
| `x360wc/w2k/` | Windows 2000 | `x360wc.w2k.x86.en.zip` |
| `x360wc/wxp/` | Windows XP, 32-bit | `x360wc.wxp.x86.en.zip` |
| `x360wc/wxp64/` | Windows XP Professional x64 Edition | `x360wc.wnet.x64.en.zip` |
| `x360wc/wvista/` | Windows Vista, 32-bit | `x360wc.wlh.x86.en.zip` |
| `x360wc/wvista64/` | Windows Vista, 64-bit | `x360wc.wlh.x64.en.zip` |
| `x360wc/w7/` | Windows 7, 32-bit | `x360wc.win7.x86.en.zip` |
| `x360wc/w7_64/` | Windows 7, 64-bit | `x360wc.win7.x64.en.zip` |

Every `x360c` build matches the same 25 pads, as its INFs name them: the
Microsoft Xbox 360 Controller (`045E:028E`), 24 Logitech, Saitek, Mad Catz
and HORI pads (the list is in the INFs), and the Microsoft Xbox 360
Wireless Gaming Receiver (`045E:0719`; from XP on also the charging cable
`045E:028F`). Install by pointing the Add New Hardware Wizard, or Update
Driver on the pad or receiver, at the folder for your system (on Vista and
7, through "Have Disk").

## `audio/` - USB audio interfaces

TASCAM's driver for its US-122 USB audio and MIDI interface, as TASCAM
released it:

| Folder | Systems | Driver | VID:PIDs |
|---|---|---|---|
| `us122/w98se-me/` | Windows 98 SE and ME | TASCAM US-122 driver 3.24 (`Us122.inf` `DriverVer` 12/19/2003,3.2.4.0) | `1604:8006` (before its firmware is loaded), `1604:8007` |

TASCAM shipped the driver as a self-extracting installer, unpacked here
without running it. The folder holds every file in it, unchanged: the
driver files and INF, and TASCAM's InstallShield setup (`SETUP.EXE`, the
cabinets and the files with them). TASCAM's manual says to run the
installer with the US-122 not connected, then connect it and let the Add
New Hardware wizard find the files; pointing Update Driver at the folder
is the other way.

## `smartcard/` - USB smart card readers

Microsoft's class driver for USB smart card readers of the CCID class
(interface class `0B`), `usbccid.sys`, which Microsoft released for 2000
and XP through Windows Update and still offers in the Microsoft Update
Catalog. Each folder is one of the catalog's cabinets, unpacked, every
file unchanged.

| Folder | Systems | Driver | Matches |
|---|---|---|---|
| `usbccid/w2k-xp/` | Windows 2000 and XP, 32-bit | "USB Smart Card reader", `usbccid.sys` 5.2.3790.2444 (`usbccid.inf` `DriverVer` 05/17/2005) | `USB\Class_0B&SubClass_00`: every CCID reader |
| `usbccid/wxp/` | Windows XP, 32-bit | "Microsoft Usbccid Smartcard Reader (WUDF)" 6.0.6001.18176, a user-mode driver, with Microsoft's framework installers | `USB\Class_0B&SubClass_00&Prot_01` and `&Prot_02` only: ICCD tokens |

Both serve the smart card service that 2000 and XP have themselves. Vista
and 7 have a CCID driver of their own. Install by plugging the reader in;
when Windows asks for a driver, point it at `smartcard\usbccid\w2k-xp\`.
`smartcard\usbccid\wxp\` is for ICCD tokens on XP.

## `storage/` - USB storage on Windows 98 SE (NUSB 3.3)

`storage/nusb33/w98se/` holds the seven Windows 98 SE USB storage files of
Maximus Decim's Native USB package 3.3 ("NUSB 3.3", English), byte for byte:
`USBSTOR.SYS`, `USBSTOR.INF`, `USBNTMAP.SYS`, `USBNTMAP.INF`,
`USBMPHLP.PDR`, `USBAUTH.SYS` and `USBU2A.SYS`. Six are Microsoft's, from
Windows Millennium (the two INFs as NUSB's author edited them); the seventh
is a third party's. They are not a device maker's driver: they are the
storage layer xHCI98's download carried in its `NUSB33\W98SE\` folder,
kept here in case an rdc-usb release needs them (for example as a Windows
98 SE control or fallback beside rdc-usb's own storage stack). No rdc-usb
release carries them yet.

They are for Windows 98 SE only (NUSB's own readme: "Only for Windows 98SE
English"). Windows ME has these files itself. Point Update Driver at the
folder for a USB storage device, or install NUSB 3.3 itself. See
[NOTICE.md](NOTICE.md), `storage/`, for whose they are and where they came
from: no licence to redistribute them has been found, and they are carried
at the owner's own risk.

## Licence

The drivers in `audio/`, `ethernet/`, `hid/`, `serial/`, `smartcard/`,
`storage/` and `wifi/` are their makers' (or authors') own files, not this repository's
to license. See [NOTICE.md](NOTICE.md) for who owns each one and where it
came from. `README.md`, `NOTICE.md`, `SHA256.TXT` and `check-sha.ps1` are
this repository's own files, released under CC0 1.0 (public domain
dedication, <https://creativecommons.org/publicdomain/zero/1.0/>).

## Checking the files

```sh
sha256sum -c SHA256.TXT
```

or, on Windows, in the repository root:

```sh
powershell -NoProfile -ExecutionPolicy Bypass -File check-sha.ps1
```

Both check every file in the driver folders against `SHA256.TXT`.
