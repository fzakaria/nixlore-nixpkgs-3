From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.versioneer: init at 0.18
Date: Sun, 14 Jan 2018 13:56:04 +0000
Message-ID: <33856.rc161398407@nixpkgs.nixlore.dev>
In-Reply-To: <33856.patch.f3c996e25d7e@nixpkgs.nixlore.dev>
References: <33856@nixpkgs.nixlore.dev> <33856.patch.f3c996e25d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33856#discussion_r161398407
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/versioneer/default.nix b/pkgs/development/python-modules/versioneer/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildPythonPackage, fetchPypi, ... }:
> +
> +
> +buildPythonPackage rec {
> +
> +  name = "${pname}-${version}";

no name
