From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xapian: init -> 1.4.8
Date: Sat, 08 Dec 2018 13:07:28 +0000
Message-ID: <49662.rc240004461@nixpkgs.nixlore.dev>
In-Reply-To: <49662.patch.f9debdad861a@nixpkgs.nixlore.dev>
References: <49662@nixpkgs.nixlore.dev> <49662.patch.f9debdad861a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49662#discussion_r240004461
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2466,6 +2466,8 @@ in {
>  
>    colored = callPackage ../development/python-modules/colored { };
>  
> +  xapian-bindings-python = callPackage ../development/libraries/xapian/bindings/python.nix { };

it's IMHO sufficient to name this either `xapian-bindings` or even just `xapian`. The `python` suffix is not needed as it's part of the `pythonPackages` set.
