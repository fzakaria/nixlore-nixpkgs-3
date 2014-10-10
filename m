From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `steam` is broken
Date: Fri, 10 Oct 2014 22:41:13 +0000
Message-ID: <4466.c58725128@nixpkgs.nixlore.dev>
In-Reply-To: <4466@nixpkgs.nixlore.dev>
References: <4466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4466#issuecomment-58725128
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want to use steam-chroot-env.
Am 11.10.2014 00:32 schrieb "Oliver Charles" notifications@github.com:

> ollie@nixos ~> nix-env -I /home/ollie -i steam
> replacing old ‘steam-1.0.0.42’
> installing ‘steam-1.0.0.42’
> ollie@nixos ~> ls -l (which steam)
> lrwxrwxrwx 2 root nixbld 68 Jan  1  1970 /home/ollie/.nix-profile/bin/steam -> /nix/store/qjf4y8q03xv3sgvvrq03g2vvyrqfav2q-steam-1.0.0.42/bin/steam*
> ollie@nixos ~> cd nixpkgs
> ollie@nixos ~/nixpkgs> git rev-parse HEAD
> 8cc3460a879ac0f6b9d07fcce42cd0277cab8507
> ollie@nixos ~/nixpkgs> steam
> Setting up Steam content in /home/ollie/.local/share/Steam
> tar (child): /usr/lib/steam/bootstraplinux_ubuntu12_32.tar.xz: Cannot open: No such file or directory
> tar (child): Error is not recoverable: exiting now
> tar: Child returned status 2
> tar: Error is not recoverable: exiting now
> Failed to extract /usr/lib/steam/bootstraplinux_ubuntu12_32.tar.xz, aborting installation.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4466.
