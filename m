From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] MacOS support for gn and v8_6_x
Date: Tue, 17 Oct 2017 14:40:04 +0000
Message-ID: <30419.rc145151427@nixpkgs.nixlore.dev>
In-Reply-To: <30419.rc144703648@nixpkgs.nixlore.dev>
References: <30419@nixpkgs.nixlore.dev> <30419.rc144703648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30419#discussion_r145151427
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/6_x.nix b/pkgs/development/libraries/v8/6_x.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchgit, fetchFromGitHub, gn, ninja, python, glib, pkgconfig
> +{ stdenv, lib, cctools, fetchgit, fetchFromGitHub, gn, ninja, python, glib, pkgconfig

Oh sure, I meant maybe there was like a `darwin.libtool` or something, not that you should shoehorn in GNU's libtool.
