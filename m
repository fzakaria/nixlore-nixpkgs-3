From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: do not redirect dlopen by default
Date: Fri, 03 May 2019 23:47:09 +0000
Message-ID: <60869.rc280957401@nixpkgs.nixlore.dev>
In-Reply-To: <60869.rc280827930@nixpkgs.nixlore.dev>
References: <60869@nixpkgs.nixlore.dev> <60869.rc280827930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60869#discussion_r280957401
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -1,4 +1,10 @@
> -{ stdenv, lib, coreutils }:
> +{ stdenv, lib, coreutils, cairo

I think it's appropriate to test against it.
