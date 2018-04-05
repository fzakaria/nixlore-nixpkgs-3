From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update my packages
Date: Thu, 05 Apr 2018 11:42:46 +0000
Message-ID: <38456.rc179433787@nixpkgs.nixlore.dev>
In-Reply-To: <38456.patch.956b31a8a547@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev> <38456.patch.956b31a8a547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456#discussion_r179433787
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12381,14 +12381,14 @@ in {
>    pygit2 = callPackage ../development/python-modules/pygit2 { };
>  
>    Babel = buildPythonPackage (rec {
> -    name = "Babel-2.3.4";
> +    name = "Babel-2.5.3";
>  
>      src = pkgs.fetchurl {

`fetchPypi`
