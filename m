From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mold: 3.0.0 -> 3.1.0, add Darwin support
Date: Sat, 02 Jan 2027 10:35:23 +0000
Message-ID: <609808.rc5121954735@nixpkgs.nixlore.dev>
In-Reply-To: <609808.patch.0dcb03308c2a@nixpkgs.nixlore.dev>
References: <609808@nixpkgs.nixlore.dev> <609808.patch.0dcb03308c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609808#discussion_r5121954735
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
> @@ -20,17 +20,17 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "mold-unwrapped";
> -  version = "3.0.0";
> +  version = "3.1.0";

https://github.com/rui314/mold/releases/tag/v3.2.0 is out. Please bump.
