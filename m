From: "jqueiroz" <jqueiroz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sslib: init at 0.2.0
Date: Fri, 02 Nov 2018 12:29:33 +0000
Message-ID: <47985.rc230357570@nixpkgs.nixlore.dev>
In-Reply-To: <47985.rc229763643@nixpkgs.nixlore.dev>
References: <47985@nixpkgs.nixlore.dev> <47985.rc229763643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47985#discussion_r230357570
X-GitHub-Login: jqueiroz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sslib/default.nix b/pkgs/development/python-modules/sslib/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchPypi, buildPythonPackage, isPy3k }:
> +
> +buildPythonPackage rec {
> +  pname = "sslib";
> +  version = "0.2.0";
> +  format = "wheel";

Thanks, I added the missing source archive to PyPI and updated the derivation accordingly.
