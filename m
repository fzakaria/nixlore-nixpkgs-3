From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sqldiff: init at 3.33.0
Date: Thu, 19 Sep 2019 18:40:18 +0000
Message-ID: <69112.rc326326309@nixpkgs.nixlore.dev>
In-Reply-To: <69112.patch.6ca39b3e2197@nixpkgs.nixlore.dev>
References: <69112@nixpkgs.nixlore.dev> <69112.patch.6ca39b3e2197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69112#discussion_r326326309
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/tools.nix b/pkgs/development/libraries/sqlite/tools.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, fetchurl, unzip, sqlite, tcl }:

```suggestion
{ stdenv, fetchurl, unzip, sqlite, tcl, Foundation }:
```
