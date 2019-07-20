From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pikepdf: init at 1.2.0
Date: Sat, 20 Jul 2019 11:25:34 +0000
Message-ID: <59908.rc305576753@nixpkgs.nixlore.dev>
In-Reply-To: <59908.rc277423939@nixpkgs.nixlore.dev>
References: <59908@nixpkgs.nixlore.dev> <59908.rc277423939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59908#discussion_r305576753
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, buildPythonPackage, python3Packages, fetchPypi, qpdf, pythonOlder }:

don't use `pythonXXPackages` at all :)
