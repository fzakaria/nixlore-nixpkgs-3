From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Sun, 11 Feb 2018 15:05:51 +0000
Message-ID: <34351.rc167437762@nixpkgs.nixlore.dev>
In-Reply-To: <34351.rc167394093@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev> <34351.rc167394093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#discussion_r167437762
X-GitHub-Login: teto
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

I copy pasted from manual-config.nix and forgot to trim it down. Will do in https://github.com/NixOS/nixpkgs/pull/34351#discussion_r167437046 sorry
