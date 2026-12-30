From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Wed, 30 Dec 2026 15:03:29 +0000
Message-ID: <596488.rc5099594613@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc5099302560@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc5099302560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5099594613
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

> Hm. I am leaning against it because like I said before, I like it more so it describes the software rather than what you can do with it. Otherwise Chromium would have "Browse the internet" and the kernel would be... "Run software"?

I agree. I was asking because I was thinking should Nix keep as close to the upstream README as possible.
