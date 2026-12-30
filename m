From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Wed, 30 Dec 2026 14:52:37 +0000
Message-ID: <596488.rc5099434036@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc5099302560@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc5099302560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5099434036
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -278,15 +328,20 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    description = "Fast usermode x86 and x86-64 emulator for Arm64 Linux";
> +    description = "A fast usermode x86 and x86-64 emulator for Arm64";

I think we should just use "Emulate x86 programs on ARM64" (from https://github.com/FEX-Emu/FEX/blob/main/Readme.md) What do you all think?
