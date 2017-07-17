From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump Zope packages to support Python 3.6
Date: Mon, 17 Jul 2017 12:27:28 +0000
Message-ID: <27351.rc127693996@nixpkgs.nixlore.dev>
In-Reply-To: <27351.patch.7d19959ac5c1@nixpkgs.nixlore.dev>
References: <27351@nixpkgs.nixlore.dev> <27351.patch.7d19959ac5c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27351#discussion_r127693996
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zconfig/default.nix b/pkgs/development/python-modules/zconfig/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, zope_testrunner
> +}:
> +
> +buildPythonPackage rec {
> +  name = "zconfig-${version}";
> +  version = "3.2.0";
> +
> +  src = pkgs.fetchurl {

`fetchPyPI`
