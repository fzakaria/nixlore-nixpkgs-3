From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Do not check for duplicated devices in mirroredBoots on UEFI
Date: Sat, 17 Sep 2016 11:59:48 +0000
Message-ID: <18625.c247765616@nixpkgs.nixlore.dev>
In-Reply-To: <18625@nixpkgs.nixlore.dev>
References: <18625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18625#issuecomment-247765616
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai this is specific to Grub, have a look at `nixos/modules/system/boot/loader/grub/grub.nix` and `nixos/modules/system/boot/loader/grub/install-grub.pl`.

I guess one can replicate this behavior to other boot loaders, but this PR is specific to Grub, since this functionality was already there and an assertion was just blocking it.
