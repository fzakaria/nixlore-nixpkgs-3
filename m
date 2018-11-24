From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyproj: 1.9.5.1 -> unstable-2018-11-13
Date: Sat, 24 Nov 2018 12:02:12 +0000
Message-ID: <50982.rc236040498@nixpkgs.nixlore.dev>
In-Reply-To: <50982.patch.6a5129961697@nixpkgs.nixlore.dev>
References: <50982@nixpkgs.nixlore.dev> <50982.patch.6a5129961697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50982#discussion_r236040498
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
> @@ -1,21 +1,26 @@
> [...]
> +    owner = "jswhit";
> +    repo = pname;
> +    rev = "78540f5ff40da92160f80860416c91ee74b7643c";
> +    sha256 = "1vq5smxmpdjxialxxglsfh48wx8kaq9sc5mqqxn4fgv1r5n1m3n9";
>    };
>  
> -  buildInputs = [ nose2 ];
> +  buildInputs = [ cython ];

We need cython when if we clone the github repo. https://github.com/jswhit/pyproj#installation
