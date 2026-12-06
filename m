From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git,chameleon-gnupg}: update
Date: Sun, 06 Dec 2026 13:18:43 +0000
Message-ID: <598119.rc4816932625@nixpkgs.nixlore.dev>
In-Reply-To: <598119.patch.3146fe276afd@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.patch.3146fe276afd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4816932625
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206131843.lVcSJE_67_GiEED_uWCO7pY_Jj8-Vdkzd0Yo217spfw@z>

> diff --git a/pkgs/by-name/se/sequoia-git/package.nix b/pkgs/by-name/se/sequoia-git/package.nix
> @@ -61,6 +63,12 @@ rustPlatform.buildRustPackage (final: {
>  
>    __structuredAttrs = true;
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];

Same here regarding the commit split.
