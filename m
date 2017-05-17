From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] broadcom-bt-firmware: init at 12.0.1.1011
Date: Wed, 17 May 2017 10:04:45 +0000
Message-ID: <25478.c302045681@nixpkgs.nixlore.dev>
In-Reply-To: <25478@nixpkgs.nixlore.dev>
References: <25478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25478#issuecomment-302045681
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

17.09pre107438.d5e18499d9 (Hummingbird)

The firmware is installed and I rebooted.
But I always thought that you should see loading the firmware in the kernel log, but I don't see it.

dmesg | grep -i blue
[    2.278007] usb 1-8: Product: Bluetooth USB Host Controller
[    2.748376] Bluetooth: Core ver 2.22
[    2.748386] Bluetooth: HCI device and connection manager initialized
[    2.748388] Bluetooth: HCI socket layer initialized
[    2.748390] Bluetooth: L2CAP socket layer initialized
[    2.748395] Bluetooth: SCO socket layer initialized
[    2.792355] Bluetooth: hci0: BCM: chip id 102 build 0683
[    2.793350] Bluetooth: hci0: BCM: product 05ac:8290
[    2.809357] Bluetooth: hci0: nixos
[    2.836831] input: Broadcom Corp. Bluetooth USB Host Controller as /devices/pci0000:00/0000:00:14.0/usb1/1-8/1-8:1.0/0003:05AC:8290.0001/input/input9
[    2.888366] hid-generic 0003:05AC:8290.0001: input,hidraw1: USB HID v1.11 Keyboard [Broadcom Corp. Bluetooth USB Host Controller] on usb-0000:00:14.0-8/input0
[    2.888457] input: Broadcom Corp. Bluetooth USB Host Controller as /devices/pci0000:00/0000:00:14.0/usb1/1-8/1-8:1.1/0003:05AC:8290.0002/input/input11
[    2.941103] hid-generic 0003:05AC:8290.0002: input,hidraw3: USB HID v1.11 Mouse [Broadcom Corp. Bluetooth USB Host Controller] on usb-0000:00:14.0-8/input1
[    4.556855] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[    4.556859] Bluetooth: BNEP socket layer initialized
[   13.059911] Bluetooth: RFCOMM TTY layer initialized
[   13.059917] Bluetooth: RFCOMM socket layer initialized
[   13.059922] Bluetooth: RFCOMM ver 1.11
