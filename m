From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_10: rc3 -> rc4 -> rc5, polly enabled by default
Date: Tue, 17 Mar 2020 20:13:07 +0000
Message-ID: <82781.rc393941860@nixpkgs.nixlore.dev>
In-Reply-To: <82781.rc393919883@nixpkgs.nixlore.dev>
References: <82781@nixpkgs.nixlore.dev> <82781.rc393919883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82781#discussion_r393941860
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
> @@ -30,16 +30,11 @@ let
>    in {
>  
>      llvm = callPackage ./llvm.nix { };

I totally managed to not add llvm.nix . Sorry, I enable it by default.
