From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.6 -> 5.6.1
Date: Mon, 10 Sep 2018 21:19:58 +0000
Message-ID: <46499.rc216476840@nixpkgs.nixlore.dev>
In-Reply-To: <46499.rc216474662@nixpkgs.nixlore.dev>
References: <46499@nixpkgs.nixlore.dev> <46499.rc216474662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46499#discussion_r216476840
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -1,11 +1,11 @@
> -{ stdenv, fetchurl, ncurses, pcre }:
> +{ stdenv, fetchurl, fetchpatch, ncurses, pcre }:

Yes, you are right. Thanks!
