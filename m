From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-fulltoc: init at 1.2.0
Date: Wed, 11 Mar 2020 08:11:41 +0000
Message-ID: <74346.rc390801187@nixpkgs.nixlore.dev>
In-Reply-To: <74346.rc390465129@nixpkgs.nixlore.dev>
References: <74346@nixpkgs.nixlore.dev> <74346.rc390465129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74346#discussion_r390801187
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix b/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildPythonPackage, fetchPypi, sphinx, pbr }:
> +
> +buildPythonPackage rec {
> +  pname = "sphinxcontrib-fulltoc";
> +  version = "1.2.0";

Fixed (but slightly differently). Thanks!
