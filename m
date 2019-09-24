From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 24 Sep 2019 18:24:50 +0000
Message-ID: <53416.rc327767405@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc322144027@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc322144027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r327767405
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymemoize/default.nix b/pkgs/development/python-modules/pymemoize/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "PyMemoize";

fixed
