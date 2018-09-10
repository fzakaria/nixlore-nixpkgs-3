From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.6 -> 5.6.1
Date: Mon, 10 Sep 2018 21:11:52 +0000
Message-ID: <46499.rc216474662@nixpkgs.nixlore.dev>
In-Reply-To: <46499.patch.cc68ac980768@nixpkgs.nixlore.dev>
References: <46499@nixpkgs.nixlore.dev> <46499.patch.cc68ac980768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46499#discussion_r216474662
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -1,11 +1,11 @@
> -{ stdenv, fetchurl, ncurses, pcre }:
> +{ stdenv, fetchurl, fetchpatch, ncurses, pcre }:

Looks like this was added by accident.
