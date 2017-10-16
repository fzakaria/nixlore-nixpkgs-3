From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Mon, 16 Oct 2017 21:48:39 +0000
Message-ID: <30484.rc144978179@nixpkgs.nixlore.dev>
In-Reply-To: <30484.patch.d7bddc27b23d@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev> <30484.patch.d7bddc27b23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#discussion_r144978179
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lightning/default.nix b/pkgs/development/libraries/lightning/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, binutils }:
> +{ stdenv, fetchurl, libbfd, binutilsOpcodes }:

don't need libbfd here, oops
