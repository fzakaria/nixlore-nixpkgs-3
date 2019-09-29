From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sanic: 19.3.1 -> 19.6.3 (and fix websockets and other issues)
Date: Sun, 29 Sep 2019 20:23:33 +0000
Message-ID: <68321.rc329368974@nixpkgs.nixlore.dev>
In-Reply-To: <68321.rc327359700@nixpkgs.nixlore.dev>
References: <68321@nixpkgs.nixlore.dev> <68321.rc327359700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68321#discussion_r329368974
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -35,6 +35,11 @@ buildPythonPackage rec {
>  
>    patches = [ ./setup.patch ];
>  
> +  # LICENCE.md gets propagated without this, causing collisions

Added
