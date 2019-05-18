From: "xaduha" <xaduha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acsccid: init at 1.1.6
Date: Sat, 18 May 2019 05:39:57 +0000
Message-ID: <49900.c493650410@nixpkgs.nixlore.dev>
In-Reply-To: <49900@nixpkgs.nixlore.dev>
References: <49900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49900#issuecomment-493650410
X-GitHub-Login: xaduha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

````
[one@nixos:/etc/nixos]$ /nix/store/v8xvfzn5y89dv15v2ckp6gzj0fdjma8c-pcsclite-1.8.24-bin/sbin/pcscd -v
pcsc-lite version 1.8.24.
Copyright (C) 1999-2002 by David Corcoran <corcoran@musclecard.com>.
Copyright (C) 2001-2015 by Ludovic Rousseau <ludovic.rousseau@free.fr>.
Copyright (C) 2003-2004 by Damien Sauveron <sauveron@labri.fr>.
Report bugs to <pcsclite-muscle@lists.alioth.debian.org>.
Enabled features: Linux x86_64-pc-linux-gnu libsystemd serial usb libudev usbdropdir=/var/lib/pcsc/drivers ipcdir=/run/pcscd configdir=/etc
````

I noticed that /var/lib/pcsc/drivers doesn't exist.
