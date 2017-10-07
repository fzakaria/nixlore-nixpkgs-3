From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: set zfsSupport false by default
Date: Sat, 07 Oct 2017 14:47:07 +0000
Message-ID: <30192.c334940123@nixpkgs.nixlore.dev>
In-Reply-To: <30192@nixpkgs.nixlore.dev>
References: <30192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30192#issuecomment-334940123
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc give me some time until tonight, my workstation is building some other stuff first.

@Mic92 I would like to have a separate one to keep the image size small.

Please check

https://github.com/NixOS/nixpkgs/blob/631ec734eb74bfdd267fda595929492bd34cfcc2/nixos/modules/system/boot/loader/grub/grub.nix#L12

where pkg.grub2 is

https://github.com/NixOS/nixpkgs/blob/631ec734eb74bfdd267fda595929492bd34cfcc2/pkgs/top-level/all-packages.nix#L2233-L2235

and 2.0.nix defines zfsSupport as default

https://github.com/NixOS/nixpkgs/blob/eb9f427d4e23af7f7da051e640024bf99a72f343/pkgs/tools/misc/grub/2.0x.nix#L5

Am I not thinking it right?
