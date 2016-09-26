From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add xdxf2slob tool and dependencies
Date: Mon, 26 Sep 2016 21:14:59 +0000
Message-ID: <18963.rc80574965@nixpkgs.nixlore.dev>
In-Reply-To: <18963.rc80560967@nixpkgs.nixlore.dev>
References: <18963@nixpkgs.nixlore.dev> <18963.rc80560967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18963#discussion_r80574965
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -19515,6 +19515,33 @@ in modules // {
> [...]
>    };
>  
> +  PyICU = buildPythonPackage rec {
> +    name = "PyICU-1.9.3";
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/P/PyICU/${name}.tar.gz";
> +      md5 = "fadaf9f85830632f915cb85875ae9a39";

Oops. Fixed now.
