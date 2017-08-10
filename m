From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: enable crypt
Date: Thu, 10 Aug 2017 06:47:46 +0000
Message-ID: <28038.rc132375277@nixpkgs.nixlore.dev>
In-Reply-To: <28038.rc132028312@nixpkgs.nixlore.dev>
References: <28038@nixpkgs.nixlore.dev> <28038.rc132028312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28038#discussion_r132375277
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
>        "--disable-dependency-tracking"   # speeds up one-time build
>        "--enable-modules"
>        "--sysconfdir=/etc"
> +      "--enable-crypt"

Done.
