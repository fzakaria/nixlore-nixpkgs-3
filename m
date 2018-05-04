From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.supervise_api: 0.4.0 -> 0.5.3
Date: Fri, 04 May 2018 06:12:08 +0000
Message-ID: <39931.rc185996720@nixpkgs.nixlore.dev>
In-Reply-To: <39931.patch.62855fc04a46@nixpkgs.nixlore.dev>
References: <39931@nixpkgs.nixlore.dev> <39931.patch.62855fc04a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39931#discussion_r185996720
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supervise_api/default.nix b/pkgs/development/python-modules/supervise_api/default.nix
> @@ -4,27 +4,27 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "supervise_api";
> -  version = "0.4.0";
> +  version = "0.5.2";
>  
>    name = "${pname}-${version}";

Please drop this line.
