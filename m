From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump Zope packages to support Python 3.6
Date: Tue, 18 Jul 2017 07:00:05 +0000
Message-ID: <27351.rc127895506@nixpkgs.nixlore.dev>
In-Reply-To: <27351.patch.4ebe73dc1bb6@nixpkgs.nixlore.dev>
References: <27351@nixpkgs.nixlore.dev> <27351.patch.4ebe73dc1bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27351#discussion_r127895506
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zope_testrunner/default.nix b/pkgs/development/python-modules/zope_testrunner/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +
> +
> +buildPythonPackage rec {
> +  name = "zope.testrunner-${version}";
> +  version = "4.7.0";
> +
> +  src = fetchurl {

fetchPypi
