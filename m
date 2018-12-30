From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncer: 0.17.0a3 -> 2018-08-05
Date: Sun, 30 Dec 2018 09:06:11 +0000
Message-ID: <53040.rc244528061@nixpkgs.nixlore.dev>
In-Reply-To: <53040.rc244523723@nixpkgs.nixlore.dev>
References: <53040@nixpkgs.nixlore.dev> <53040.rc244523723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53040#discussion_r244528061
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
> @@ -1,27 +1,28 @@
> [...]
>  
>  # Packaging documentation at:
>  # https://github.com/untitaker/vdirsyncer/blob/master/docs/packaging.rst
> -let
> -  pythonPackages = python3Packages;
> -  version = "0.17.0a3";
> +python3Packages.buildPythonApplication rec {
> +  version = "2018-08-05";

Thanks, forgot about that.
