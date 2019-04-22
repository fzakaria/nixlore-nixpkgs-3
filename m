From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pikepdf: init at 1.2.0
Date: Mon, 22 Apr 2019 20:26:39 +0000
Message-ID: <59908.rc277423939@nixpkgs.nixlore.dev>
In-Reply-To: <59908.patch.7f6f06311815@nixpkgs.nixlore.dev>
References: <59908@nixpkgs.nixlore.dev> <59908.patch.7f6f06311815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59908#discussion_r277423939
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, buildPythonPackage, python3Packages, fetchPypi, qpdf, pythonOlder }:

Don't take version specific arguments, use `pythonPackages` instead
