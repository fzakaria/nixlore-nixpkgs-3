From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Wed, 09 Jan 2019 23:28:29 +0000
Message-ID: <22014.c452908668@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-452908668
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone succeeded in booting NixOS from USB without any SD-card?

To enable USB boot, I followed the instructions on

https://www.raspberrypi.org/documentation/hardware/raspberrypi/bootmodes/msd.md

If I flash Raspbian to an USB device then it boots but if I flash a NixOS install image to the same USB device it does not boot. I am using a "Sandisk Cruzer Fit 16GB" which is a compatible USB device according to

https://www.raspberrypi.org/blog/pi-3-booting-part-i-usb-mass-storage-boot/
