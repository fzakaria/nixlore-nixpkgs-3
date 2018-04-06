From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Fri, 06 Apr 2018 02:40:53 +0000
Message-ID: <33903.rc179648562@nixpkgs.nixlore.dev>
In-Reply-To: <33903.rc179630620@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.rc179630620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r179648562
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/lua.md b/doc/languages-frameworks/lua.md
> @@ -0,0 +1,262 @@
> [...]
> +
> +The `buildLuaPackage` function is implemented in `pkgs/development/interpreters/lua-5/build-lua-package.nix`
> +The following is an example:
> +```nix
> +
> +buildLuaPackage rec {
> +  version = "3.3.1";
> +  pname = "pytest";

thanks for looking at it. I pushed a fix. Note that I will improve the commit message once all reviews are adressed (rebase + autosquash sometimes trigger conflicts so I end up prefering to soft reset and copy/rewrite commit messages).
