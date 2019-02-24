From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixes several broken python packages for python-unstable
Date: Sun, 24 Feb 2019 23:22:25 +0000
Message-ID: <56312.rc259647340@nixpkgs.nixlore.dev>
In-Reply-To: <56312.rc259645707@nixpkgs.nixlore.dev>
References: <56312@nixpkgs.nixlore.dev> <56312.rc259645707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56312#discussion_r259647340
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pint/default.nix b/pkgs/development/python-modules/pint/default.nix
> @@ -1,21 +1,26 @@
> [...]
>  , fetchPypi
> +, isPy27
> +, funcsigs
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "pint";
> +  pname = "Pint";

fixed.
