From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Mon, 12 Jun 2017 17:32:55 +0000
Message-ID: <26021.rc121476538@nixpkgs.nixlore.dev>
In-Reply-To: <26021.rc121142706@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev> <26021.rc121142706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#discussion_r121476538
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdbm/default.nix b/pkgs/development/libraries/gdbm/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl }:
> +{ stdenv, lib, fetchurl }:

There was one other use of `stdenv.lib`, so I shortened it.
