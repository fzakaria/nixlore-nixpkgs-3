From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Do not check for duplicated devices in mirroredBoots on UEFI
Date: Sat, 17 Sep 2016 12:36:08 +0000
Message-ID: <18625.c247767091@nixpkgs.nixlore.dev>
In-Reply-To: <18625@nixpkgs.nixlore.dev>
References: <18625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18625#issuecomment-247767091
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grub maintains synchronization between esp partitions? Wow.
On 17/09/2016 9:59 PM, "jokogr" notifications@github.com wrote:

> @CMCDragonkai https://github.com/CMCDragonkai this is specific to Grub,
> have a look at nixos/modules/system/boot/loader/grub/grub.nix and
> nixos/modules/system/boot/loader/grub/install-grub.pl.
> 
> I guess one can replicate this behavior to other boot loaders, this PR is
> specific to Grub, since this functionality was already there and an
> assertion was just blocking it.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/18625#issuecomment-247765616, or mute
> the thread
> https://github.com/notifications/unsubscribe-auth/AAnHHbfttsJZ54pGCEOsT1GQFUgGc9A7ks5qq9Y5gaJpZM4J92h3
> .
