From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mopidy-gmusic: 1.0.0 -> 2.0.0
Date: Thu, 24 Nov 2016 03:30:42 +0000
Message-ID: <20675.rc89431129@nixpkgs.nixlore.dev>
In-Reply-To: <20675.patch.99e6b63199e3@nixpkgs.nixlore.dev>
References: <20675@nixpkgs.nixlore.dev> <20675.patch.99e6b63199e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20675#discussion_r89431129
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycryptodome/default.nix b/pkgs/development/python-modules/pycryptodome/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, fetchurl, python, buildPythonPackage, gmp }:
> +
> +buildPythonPackage rec {

I can move this into the top level python packages file - I put it here to match pycrypto since pycryptodome is a fork of pycrypto.  Open to thoughts on this.
