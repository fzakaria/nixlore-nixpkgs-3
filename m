From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.arrow: 0.7.0 -> 0.10.0
Date: Fri, 21 Jul 2017 13:04:05 +0000
Message-ID: <27524.rc128756508@nixpkgs.nixlore.dev>
In-Reply-To: <27524.patch.ce67c7c1aca1@nixpkgs.nixlore.dev>
References: <27524@nixpkgs.nixlore.dev> <27524.patch.ce67c7c1aca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27524#discussion_r128756508
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -765,15 +765,15 @@ in {
>  
>    arrow = buildPythonPackage rec {
>      name = "arrow-${version}";
> -    version = "0.7.0";
> +    version = "0.10.0";
>  
>      src = pkgs.fetchurl {

Can you also switch to `fetchPypi`?
