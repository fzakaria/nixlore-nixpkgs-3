From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init: pebble-sdk at 4.5
Date: Sun, 11 Feb 2018 08:23:03 +0000
Message-ID: <23445.rc167424832@nixpkgs.nixlore.dev>
In-Reply-To: <23445.patch.fa08276fe4ff@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev> <23445.patch.fa08276fe4ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445#discussion_r167424832
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/pebblesdk/default.nix b/pkgs/development/mobile/pebblesdk/default.nix
> @@ -0,0 +1,77 @@
> +{ pkgs, stdenv, lib, fetchurl, makeWrapper
> +, python27, python27Packages

either `python27` or `python27Packages`
