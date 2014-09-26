From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cryptodisk support for Grub
Date: Fri, 26 Sep 2014 14:54:34 +0000
Message-ID: <4193.c56972332@nixpkgs.nixlore.dev>
In-Reply-To: <4193@nixpkgs.nixlore.dev>
References: <4193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4193#issuecomment-56972332
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally i got the "real full-disk encryption" thing running with btrfs subvolumes. But i had to add "cryptdevice" kernel parameter manually with "boot.kernelParams". The downside is that i have to type my passphrase two times to let the system boot and the keyboard layout of Grub is "us" ;-) .

@fpletz could you briefly explain how this "GRUB_ENABLE_CRYPTODISK" option work ?
