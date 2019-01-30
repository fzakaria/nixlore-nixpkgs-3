From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Wed, 30 Jan 2019 17:10:04 +0000
Message-ID: <52580.rc252351701@nixpkgs.nixlore.dev>
In-Reply-To: <52580.patch.a4a7243a57bd@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.patch.a4a7243a57bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r252351701
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-swagger/default.nix b/pkgs/development/python-modules/aiohttp-swagger/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, 
> +  aiohttp, flake8, jinja2, pytest, pytest-aiohttp, pyyaml }:
> +
> +buildPythonPackage rec {
> +  pname = "aiohttp-swagger";
> +  version = "1.0.5";
> +

```suggestion

   # we're fetching from GitHub because tests weren't distributed on PyPi
```
