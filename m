From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Sun, 11 Feb 2018 17:31:32 +0000
Message-ID: <34351.rc167442569@nixpkgs.nixlore.dev>
In-Reply-To: <34351.rc167394093@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev> <34351.rc167394093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#discussion_r167442569
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -1,3 +1,11 @@
> +{ buildPackages, runCommand, nettools, bc, perl, gmp, libmpc, mpfr, openssl
> +, ncurses
> +, libelf
> +, utillinux
> +, writeTextFile, ubootTools
> +, callPackage
> +}:
> +

When doing this, we might also clean up the parameters in `<nixpkgs/pkgs/os-specific/linux/kernel/linux-*.nix>`.
