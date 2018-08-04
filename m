From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sat, 04 Aug 2018 22:43:04 +0000
Message-ID: <44446.rc207721340@nixpkgs.nixlore.dev>
In-Reply-To: <44446.rc207704479@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.rc207704479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207721340
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, pythonPackages, fetchurl, fetchFromGitHub }:
> +{ lib, pkgs, stdenv, python2Packages, fetchurl, fetchFromGitHub, fetchpatch }:

Sorry, I must have messed something up when rebasing.
