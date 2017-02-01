From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update pythonPackages.pep257
Date: Wed, 01 Feb 2017 13:07:57 +0000
Message-ID: <22325.rc98889066@nixpkgs.nixlore.dev>
In-Reply-To: <22325.rc98780830@nixpkgs.nixlore.dev>
References: <22325@nixpkgs.nixlore.dev> <22325.rc98780830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22325#discussion_r98889066
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5126,24 +5126,7 @@ in {
> [...]
> -
> -     meta = {
> -       homepage = https://github.com/anderslime/pytest-pep257;
> -       description = "py.test plugin for PEP257";
> -       license = licenses.mit;
> -     };
> -  };
> +  pytestpep257 = callPackage ../development/python-modules/pytestpep257.nix { };

Done.
