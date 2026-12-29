From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 16:12:08 +0000
Message-ID: <596488.rc5088108298@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc5087559168@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc5087559168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5088108298
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -268,15 +344,20 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    description = "Fast usermode x86 and x86-64 emulator for Arm64 Linux";
> +    description = "Fast usermode x86 and x86-64 emulator for Arm64 Linux and Wine";

I'll take the "Emulate x86 Programs on ARM64" from https://github.com/FEX-Emu/FEX/blob/main/Readme.md
