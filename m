From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 15:22:01 +0000
Message-ID: <596488.rc5087559168@nixpkgs.nixlore.dev>
In-Reply-To: <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5087559168
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229152201.dBqbEbHwVMEP9LoPb4-2EDPW8FbD2iwaKEf5XSjUiQM@z>

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -268,15 +344,20 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    description = "Fast usermode x86 and x86-64 emulator for Arm64 Linux";
> +    description = "Fast usermode x86 and x86-64 emulator for Arm64 Linux and Wine";

```suggestion
    description = "Fast usermode x86 and x86-64 emulator for Arm64";
```
