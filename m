From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Various GNOME leaf package updates
Date: Tue, 19 Nov 2019 23:33:17 +0000
Message-ID: <73790.rc348224723@nixpkgs.nixlore.dev>
In-Reply-To: <73790.rc348221207@nixpkgs.nixlore.dev>
References: <73790@nixpkgs.nixlore.dev> <73790.rc348221207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73790#discussion_r348224723
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -958,6 +958,8 @@ in {
>  
>    pydocumentdb = callPackage ../development/python-modules/pydocumentdb { };
>  
> +  PyDrive = callPackage ../development/python-modules/PyDrive { };

https://nixos.org/nixpkgs/manual/#contributing `attribute names` and the one about the `name` attribute is much harder to fine. (or maybe the latter isn't documented yet).
