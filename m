From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update vdirsyncer (+ one dep), khard
Date: Wed, 18 Oct 2017 11:50:31 +0000
Message-ID: <29107.rc145389786@nixpkgs.nixlore.dev>
In-Reply-To: <29107.patch.29fb80d05633@nixpkgs.nixlore.dev>
References: <29107@nixpkgs.nixlore.dev> <29107.patch.29fb80d05633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29107#discussion_r145389786
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click-log/default.nix b/pkgs/development/python-modules/click-log/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildPythonPackage, fetchurl, click }:
> +
> +buildPythonPackage rec {
> +  version = "0.2.0";
> +  name = "click-log-${version}";
> +
> +  src = fetchurl {

fetchPypi
