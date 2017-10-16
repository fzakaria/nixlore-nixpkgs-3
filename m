From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] MacOS support for gn and v8_6_x
Date: Mon, 16 Oct 2017 05:27:16 +0000
Message-ID: <30419.rc144757314@nixpkgs.nixlore.dev>
In-Reply-To: <30419.rc144703648@nixpkgs.nixlore.dev>
References: <30419@nixpkgs.nixlore.dev> <30419.rc144703648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30419#discussion_r144757314
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/6_x.nix b/pkgs/development/libraries/v8/6_x.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchgit, fetchFromGitHub, gn, ninja, python, glib, pkgconfig
> +{ stdenv, lib, cctools, fetchgit, fetchFromGitHub, gn, ninja, python, glib, pkgconfig

I overhear people talk about this Darwin vs GNU libtool a lot (or is it just a really old version?). Maybe there is an attributes already?
