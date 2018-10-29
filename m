From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.Pyro4: new package (at version 4.74)
Date: Mon, 29 Oct 2018 10:30:01 +0000
Message-ID: <49351.rc228870639@nixpkgs.nixlore.dev>
In-Reply-To: <49351.rc228868644@nixpkgs.nixlore.dev>
References: <49351@nixpkgs.nixlore.dev> <49351.rc228868644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49351#discussion_r228870639
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4682,7 +4682,11 @@ in {
> [...]
>    PyStemmer = callPackage ../development/python-modules/pystemmer {};
>  
> -  Pyro = callPackage ../development/python-modules/pyro { };
> +  serpent = callPackage ../development/python-modules/serpent { };
> +
> +  selectors34 = callPackage ../development/python-modules/selectors34 { };
> +
> +  Pyro4 = callPackage ../development/python-modules/pyro4 { };

Right
