From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Upgrade and fix few broken python packages
Date: Thu, 29 Nov 2018 15:58:47 +0000
Message-ID: <51230.rc237546964@nixpkgs.nixlore.dev>
In-Reply-To: <51230.rc237544309@nixpkgs.nixlore.dev>
References: <51230@nixpkgs.nixlore.dev> <51230.rc237544309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51230#discussion_r237546964
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quandl/default.nix b/pkgs/development/python-modules/quandl/default.nix
> @@ -1,27 +1,20 @@
> [...]
>    pyOpenSSL ? null, ndg-httpsclient ? null, pyasn1 ? null
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "quandl";
> -  version = "3.2.1";
> -  sha256 = "0vc0pzs2px9yaqkqcmd2m1b2bq1iils8fs0xbl0989hjq791a4jr";
> +  pname = "Quandl";

This is why I changed the `pname`. Exactly because it had the wrong name in the first place. https://pypi.org/project/Quandl/
