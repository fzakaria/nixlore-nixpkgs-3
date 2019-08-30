From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: update for the Qt5 change (#65399)
Date: Fri, 30 Aug 2019 11:19:45 +0000
Message-ID: <67727.rc319468478@nixpkgs.nixlore.dev>
In-Reply-To: <67727.rc319355778@nixpkgs.nixlore.dev>
References: <67727@nixpkgs.nixlore.dev> <67727.rc319355778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67727#discussion_r319468478
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, fetchFromGitHub, python3, python3Packages, zbar, secp256k1
> +{ stdenv, fetchurl, fetchFromGitHub, qt5, python3, python3Packages, zbar, secp256k1
>  , enableQt ? !stdenv.isDarwin

Conditional now.
