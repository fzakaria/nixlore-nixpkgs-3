From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.simanneal: init at 0.4.1
Date: Sat, 23 Sep 2017 06:28:02 +0000
Message-ID: <29691.rc140627475@nixpkgs.nixlore.dev>
In-Reply-To: <29691.patch.dd9959295205@nixpkgs.nixlore.dev>
References: <29691@nixpkgs.nixlore.dev> <29691.patch.dd9959295205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29691#discussion_r140627475
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simanneal/default.nix b/pkgs/development/python-modules/simanneal/default.nix
> @@ -0,0 +1,17 @@
> +{ lib, fetchurl, buildPythonPackage }:
> +
> +buildPythonPackage rec {
> +  version = "0.4.1";
> +  name = "simanneal-${version}";
> +
> +  src = fetchurl {

fetchPypi
