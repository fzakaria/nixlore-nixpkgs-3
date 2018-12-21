From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Fri, 21 Dec 2018 18:05:05 +0000
Message-ID: <52580.rc243652803@nixpkgs.nixlore.dev>
In-Reply-To: <52580.patch.ea70d67235ce@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.patch.ea70d67235ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243652803
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickclick/default.nix b/pkgs/development/python-modules/clickclick/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "1rij9ws9nhsmagiy1vclzliiqfkxi006rf65qvrw1k3sm2s8p5g0";
> +  };
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ flake8 click pyyaml six ];
> +
> +  checkPhase = ''
> +    py.test

Why not?
```suggestion
    pytest
```
