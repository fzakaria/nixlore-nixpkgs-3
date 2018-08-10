From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil
Date: Fri, 10 Aug 2018 07:30:20 +0000
Message-ID: <44847.rc209167832@nixpkgs.nixlore.dev>
In-Reply-To: <44847@nixpkgs.nixlore.dev>
References: <44847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44847#discussion_r209167832
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, git, openssl, autoconf, pkgs, makeStaticLibraries, version, SRC }:
> +{ stdenv, git, openssl, autoconf, pkgs, makeStaticLibraries, version, SRC, git-version }:

The `git-version` argument isn't used anywhere. Why did you add it?
