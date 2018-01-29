From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.supervise_api: 0.2.0 -> 0.3.0
Date: Mon, 29 Jan 2018 02:01:55 +0000
Message-ID: <34359.rc164323902@nixpkgs.nixlore.dev>
In-Reply-To: <34359.patch.bce1355a5f6d@nixpkgs.nixlore.dev>
References: <34359@nixpkgs.nixlore.dev> <34359.patch.bce1355a5f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34359#discussion_r164323902
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supervise_api/default.nix b/pkgs/development/python-modules/supervise_api/default.nix
> @@ -8,13 +8,13 @@
>  
>  buildPythonPackage rec {
>    pname = "supervise_api";
> -  version = "0.2.0";
> +  version = "0.3.0";
>  
>    name = "${pname}-${version}";

Please remove `name`.
