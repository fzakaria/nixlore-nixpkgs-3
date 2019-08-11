From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Sun, 11 Aug 2019 17:30:25 +0000
Message-ID: <66249.rc312747921@nixpkgs.nixlore.dev>
In-Reply-To: <66249.rc312741036@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev> <66249.rc312741036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#discussion_r312747921
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchurl, autoPatchelfHook
> +, zlib, ncurses, gpm

OK, done.  Still builds on osx, except i can't have `gpm` as a `buildInput` since it's not supported on osx.
