From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Wed, 30 Dec 2026 12:15:01 +0000
Message-ID: <596488.rc5097872398@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc5097847781@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc5097847781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5097872398
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -268,15 +324,21 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    description = "Fast usermode x86 and x86-64 emulator for Arm64 Linux";
> +    # Tagline taken from https://github.com/FEX-Emu/FEX/blob/main/Readme.md

Also I feel like old tagline was better. It described the software accurately, this one describes what you can do with it instead
