From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add some Guile packages
Date: Tue, 29 Dec 2020 04:39:09 +0000
Message-ID: <79650.rc549565257@nixpkgs.nixlore.dev>
In-Reply-To: <79650.patch.99854c0075d7@nixpkgs.nixlore.dev>
References: <79650@nixpkgs.nixlore.dev> <79650.patch.99854c0075d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79650#discussion_r549565257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-sqlite3/default.nix b/pkgs/development/guile-modules/guile-sqlite3/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl, autoreconfHook, pkgconfig, guile, sqlite }:

```suggestion
{ stdenv, fetchurl, autoreconfHook, pkg-config, guile, sqlite }:

```
