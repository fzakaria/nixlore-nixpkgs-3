From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Sat, 09 May 2020 07:01:37 +0000
Message-ID: <85463.rc422461526@nixpkgs.nixlore.dev>
In-Reply-To: <85463.rc421681053@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.rc421681053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r422461526
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
> @@ -0,0 +1,53 @@
> +{ stdenv, fetchFromGitHub, fetchFromGitLab, guile, libgit2
> +, autoreconfHook, pkg-config, texinfo
> +}:
> +
> +let
> +  bytestructures = stdenv.mkDerivation rec {

Migrated to it's own file
