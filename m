From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mopidy-gmusic: 1.0.0 -> 2.0.0
Date: Thu, 24 Nov 2016 10:24:40 +0000
Message-ID: <20675.rc89469862@nixpkgs.nixlore.dev>
In-Reply-To: <20675.rc89431129@nixpkgs.nixlore.dev>
References: <20675@nixpkgs.nixlore.dev> <20675.rc89431129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20675#discussion_r89469862
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycryptodome/default.nix b/pkgs/development/python-modules/pycryptodome/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, fetchurl, python, buildPythonPackage, gmp }:
> +
> +buildPythonPackage rec {

no, it's good to leave it here, since `python-packages.nix` is getting way too big and having a function is more flexible as well.
