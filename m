From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: 6-2017-q2-update -> 7-2018-q2-update
Date: Sun, 30 Sep 2018 08:23:23 +0000
Message-ID: <47542.rc221451521@nixpkgs.nixlore.dev>
In-Reply-To: <47542.rc221445135@nixpkgs.nixlore.dev>
References: <47542@nixpkgs.nixlore.dev> <47542.rc221445135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47542#discussion_r221451521
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6744,7 +6744,8 @@ with pkgs;
>      ncurses = pkgsi686Linux.ncurses5;
>    };
>    gcc-arm-embedded-6 = callPackage ../development/compilers/gcc-arm-embedded/6 {};
> -  gcc-arm-embedded = gcc-arm-embedded-6;
> +  gcc-arm-embedded-7 = callPackage ../development/compilers/gcc-arm-embedded/7 {};
> +  gcc-arm-embedded = gcc-arm-embedded-7;

Updated in eaa8bb5be5e7b41ff1fe4aa6bc104c010ccfe1f8
