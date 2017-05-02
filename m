From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-stevedore: 1.7.0 -> 1.21.0
Date: Tue, 02 May 2017 19:12:35 +0000
Message-ID: <25453.rc114400558@nixpkgs.nixlore.dev>
In-Reply-To: <25453.rc114400464@nixpkgs.nixlore.dev>
References: <25453@nixpkgs.nixlore.dev> <25453.rc114400464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25453#discussion_r114400558
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stevedore/default.nix b/pkgs/development/python-modules/stevedore/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "12sg88ax0lv2sxr685rqdaxm9gryjrpj4fvax459zvwy1r4n83ma";
> +  };
> +
> +  doCheck = false;

It was disabled before, didn't check.
