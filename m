From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppclean: 2018-05-12 -> 0.13
Date: Fri, 09 Aug 2019 21:23:49 +0000
Message-ID: <66373.rc312652508@nixpkgs.nixlore.dev>
In-Reply-To: <66373.patch.33bd7a1ff561@nixpkgs.nixlore.dev>
References: <66373@nixpkgs.nixlore.dev> <66373.patch.33bd7a1ff561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66373#discussion_r312652508
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cppclean/default.nix b/pkgs/development/tools/cppclean/default.nix
> @@ -3,14 +3,14 @@
>  with python3Packages;
>  
>  buildPythonApplication rec {
> -  name = "cppclean-unstable-${version}";
> -  version = "2018-05-12";
> +  name = "cppclean-${version}";
> +  version = "v0.13";

Please move the v prefix to ``rev`` and also consider using ``pname``.
