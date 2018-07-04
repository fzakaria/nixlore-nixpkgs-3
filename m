From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.keyutils: fix build
Date: Wed, 04 Jul 2018 08:50:14 +0000
Message-ID: <42950.rc200053168@nixpkgs.nixlore.dev>
In-Reply-To: <42950@nixpkgs.nixlore.dev>
References: <42950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42950#discussion_r200053168
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlitebrowser/default.nix b/pkgs/development/tools/database/sqlitebrowser/default.nix
> @@ -1,5 +1,6 @@
>  { mkDerivation, lib, fetchFromGitHub, cmake, antlr
> -, qtbase, qttools, qscintilla, sqlite }:
> +, qtbase, qttools, qscintilla, sqlite
> +}:

This change has nothing to do with keyutils.
