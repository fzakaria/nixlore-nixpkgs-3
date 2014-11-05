From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Wed, 05 Nov 2014 08:58:38 +0000
Message-ID: <4678.c61777268@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-61777268
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About unetbootin, it seems a known problem: https://wiki.archlinux.org/index.php/USB_flash_installation_media#Using_UNetbootin
However, as long as this new iso boots everywhere I don't see the point of using unetbootin. @wmertens just to ensure, is the boot loader isolinux? Perhaps you used an old iso still with grub.
