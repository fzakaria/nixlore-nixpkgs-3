From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python: add geographiclib and update geopy
Date: Tue, 11 Dec 2018 11:57:41 +0000
Message-ID: <51839.rc240580694@nixpkgs.nixlore.dev>
In-Reply-To: <51839.patch.573109b23877@nixpkgs.nixlore.dev>
References: <51839@nixpkgs.nixlore.dev> <51839.patch.573109b23877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51839#discussion_r240580694
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geopy/default.nix b/pkgs/development/python-modules/geopy/default.nix
> @@ -11,7 +11,7 @@
>  buildPythonPackage rec {
>    pname = "geopy";
>    version = "1.18.0";
> -  disabled = !isPy27;
> +  disabled = false;

Maybe just remove the line completely?
