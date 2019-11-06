From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-geiger: fix darwin build
Date: Wed, 06 Nov 2019 23:07:35 +0000
Message-ID: <72927.rc343375979@nixpkgs.nixlore.dev>
In-Reply-To: <72927.rc343358766@nixpkgs.nixlore.dev>
References: <72927@nixpkgs.nixlore.dev> <72927.rc343358766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72927#discussion_r343375979
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-geiger/default.nix b/pkgs/development/tools/rust/cargo-geiger/default.nix
> @@ -1,6 +1,8 @@
>  { stdenv, lib, fetchFromGitHub
>  , rustPlatform, pkgconfig
> -, openssl, Security }:
> +, openssl
> +# darwin

it was just a note to say those are darwin dependencies, didn't mean the top-level import.
