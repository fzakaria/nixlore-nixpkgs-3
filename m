From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] u-boot: Add Raspberry Pi 4 build
Date: Mon, 11 Nov 2019 09:33:31 +0000
Message-ID: <70796.c552364342@nixpkgs.nixlore.dev>
In-Reply-To: <70796@nixpkgs.nixlore.dev>
References: <70796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70796#issuecomment-552364342
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the current state of this branch, adding a bcm2711-rpi-4-b.dtb to the root of the FIRMWARE partition of the sd_image will make u-boot successfully boot. 

yes, u-boot starts up fine.

>  Though, since mainline kernel does not yet have the rpi 4 device tree, it fails to continue booting.

And there i'm stuck on 'Starting kernel...` (extlinux.conf is read alright).
So that must be why i got stuck here.
