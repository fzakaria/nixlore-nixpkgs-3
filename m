From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.typeguard: init at 2.3.1
Date: Thu, 20 Apr 2017 05:44:02 +0000
Message-ID: <25040.rc112369417@nixpkgs.nixlore.dev>
In-Reply-To: <25040.patch.c1e45e817dec@nixpkgs.nixlore.dev>
References: <25040@nixpkgs.nixlore.dev> <25040.patch.c1e45e817dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25040#discussion_r112369417
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -23151,6 +23151,26 @@ in {
>      };
>    };
>  
> +  typeguard = buildPythonPackage rec {
> +    name = "typeguard-${version}";
> +    version = "2.1.3";
> +
> +    src = pkgs.fetchurl {

fetchpypi can be used here.
