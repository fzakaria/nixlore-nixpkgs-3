From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlnj: 110.91 -> 110.95, add 64-bit support
Date: Wed, 04 Dec 2019 18:38:07 +0000
Message-ID: <74745.rc353914145@nixpkgs.nixlore.dev>
In-Reply-To: <74745.patch.6f8022774eb6@nixpkgs.nixlore.dev>
References: <74745@nixpkgs.nixlore.dev> <74745.patch.6f8022774eb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74745#discussion_r353914145
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8723,9 +8723,7 @@ in
>    shmig = callPackage ../development/tools/database/shmig { };
>  
>    smlnjBootstrap = callPackage ../development/compilers/smlnj/bootstrap.nix { };
> -  smlnj = if stdenv.isDarwin
> -            then callPackage ../development/compilers/smlnj { }
> -            else pkgsi686Linux.callPackage ../development/compilers/smlnj { };

💯
