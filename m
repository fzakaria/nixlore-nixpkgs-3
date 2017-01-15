From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add servant sphinx docs to build
Date: Sun, 15 Jan 2017 20:19:59 +0000
Message-ID: <21900.rc96146735@nixpkgs.nixlore.dev>
In-Reply-To: <21900.rc96146380@nixpkgs.nixlore.dev>
References: <21900@nixpkgs.nixlore.dev> <21900.rc96146380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21900#discussion_r96146735
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1,4 +1,4 @@
> -{ pkgs }:
> +{ stdenv, pkgs }:

I don't know ... my feeling is that once you expect the entire frickin' package set as an argument, it's kind of silly to add other arguments on top of that. That's why I asked.
