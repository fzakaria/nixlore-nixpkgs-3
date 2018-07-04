From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: fix build
Date: Wed, 04 Jul 2018 22:52:55 +0000
Message-ID: <43047.rc200208103@nixpkgs.nixlore.dev>
In-Reply-To: <43047.patch.4f15883ada69@nixpkgs.nixlore.dev>
References: <43047@nixpkgs.nixlore.dev> <43047.patch.4f15883ada69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43047#discussion_r200208103
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlitebrowser/default.nix b/pkgs/development/tools/database/sqlitebrowser/default.nix
> @@ -1,5 +1,6 @@
> -{ mkDerivation, lib, fetchFromGitHub, cmake, antlr
> -, qtbase, qttools, qscintilla, sqlite }:
> +{ mkDerivation, lib, fetchFromGitHub, qmake, antlr, qscintilla
> +, qtbase, qttools, sqlite

Did you mean to move `qscintilla` up?
