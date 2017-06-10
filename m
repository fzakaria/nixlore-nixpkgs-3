From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grammalecte: init at v0.5.17
Date: Sat, 10 Jun 2017 22:09:07 +0000
Message-ID: <26505.rc121267330@nixpkgs.nixlore.dev>
In-Reply-To: <26505.rc121266894@nixpkgs.nixlore.dev>
References: <26505@nixpkgs.nixlore.dev> <26505.rc121266894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26505#discussion_r121267330
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7126,6 +7126,30 @@ in {
>      };
>    };
>  
> +  grammalecte = buildPythonPackage rec {

If it is a python library then you can keep it here. However move the expression to `python-modules` as described in the header of this file and only keep a reference here.
