From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update pythonPackages.pep257
Date: Tue, 31 Jan 2017 21:56:21 +0000
Message-ID: <22325.rc98780830@nixpkgs.nixlore.dev>
In-Reply-To: <22325.patch.9d1e20350189@nixpkgs.nixlore.dev>
References: <22325@nixpkgs.nixlore.dev> <22325.patch.9d1e20350189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22325#discussion_r98780830
X-GitHub-Login: FRidh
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

its called `pytest-pep257`, let's rename it.
https://pypi.org/project/pytest-pep257/
