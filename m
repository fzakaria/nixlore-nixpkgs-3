From: "jtrakk" <jtrakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to bind mount on certain hard drives
Date: Thu, 04 Jun 2020 08:34:51 +0000
Message-ID: <67465.c638699834@nixpkgs.nixlore.dev>
In-Reply-To: <67465@nixpkgs.nixlore.dev>
References: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465#issuecomment-638699834
X-GitHub-Login: jtrakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get it with `/mnt/dev/nix/store/gispa2laayl2bh2v5dsk3pmcsp943mgc-NetworkManager.conf.drv.chroot` on NixOS 20.09pre226148.0f5ce2fac0c.
The target partition is mounted LUKS, and the error occurs under both ext4 and btrfs.

Drive is "Samsung SSD 860 EVO" (SATA), similar to the "Samsung SSD 850 EVO" in @EliotBarriot's case above.
