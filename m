From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.parsy: init at 1.2.0
Date: Mon, 16 Jul 2018 18:47:09 +0000
Message-ID: <43631.rc202784291@nixpkgs.nixlore.dev>
In-Reply-To: <43631.patch.2977fb19caba@nixpkgs.nixlore.dev>
References: <43631@nixpkgs.nixlore.dev> <43631.patch.2977fb19caba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43631#discussion_r202784291
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsy/default.nix b/pkgs/development/python-modules/parsy/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, pkgs, buildPythonPackage, fetchPypi, pythonOlder, pytest }:

no `pkgs`
