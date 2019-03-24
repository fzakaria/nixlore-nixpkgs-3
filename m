From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: change serial bit rate to 115200
Date: Sun, 24 Mar 2019 12:18:50 +0000
Message-ID: <58196.c475953481@nixpkgs.nixlore.dev>
In-Reply-To: <58196@nixpkgs.nixlore.dev>
References: <58196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58196#issuecomment-475953481
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other OSs:
OpenBSD: [differs by architecture](https://github.com/openbsd/src/search?q=f%3Attys+%28115200+OR+9600+OR+38400%29&unscoped_q=f%3Attys+%28115200+OR+9600+OR+38400%29)
debian-installer: [115200 on ARM](https://salsa.debian.org/installer-team/debian-installer/blob/e074a12260e09a91e9a3273508396059e8643534/build/boot/arm/bootscr.mx5#L3). Not set on other architectures? 
pfSense: [115200, changed from 9600](https://docs.netgate.com/pfsense/en/latest/hardware/console-types.html)
Arch Linux: [Not enabled? (no "SERIAL" directive)](https://git.archlinux.org/svntogit/packages.git/plain/syslinux/trunk/syslinux.cfg?id=2dddc30e98b305697af8bebf8d2f81239495b0ab)
