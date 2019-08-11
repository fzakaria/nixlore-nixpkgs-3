From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Sun, 11 Aug 2019 14:20:39 +0000
Message-ID: <66249.rc312741036@nixpkgs.nixlore.dev>
In-Reply-To: <66249.patch.4673896662e1@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev> <66249.patch.4673896662e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#discussion_r312741036
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchurl, autoPatchelfHook
> +, zlib, ncurses, gpm

Sorry, forgot to mention you have to add these to
`buildInputs`.
