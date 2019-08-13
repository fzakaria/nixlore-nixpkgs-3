From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Tue, 13 Aug 2019 02:14:47 +0000
Message-ID: <66534.rc313197545@nixpkgs.nixlore.dev>
In-Reply-To: <66534.rc313112216@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev> <66534.rc313112216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#discussion_r313197545
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rivalcfg/default.nix b/pkgs/misc/rivalcfg/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl, python3Packages }:
> +
> +with python3Packages; buildPythonPackage rec {

python3Package, python37Packages, python3.pkgs are all aliases of each other.
