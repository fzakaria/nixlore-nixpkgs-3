From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toml2nix: init at 0.1.1
Date: Sun, 13 Jan 2019 22:18:46 +0000
Message-ID: <53883.rc247365257@nixpkgs.nixlore.dev>
In-Reply-To: <53883.patch.0e17c2b8c01d@nixpkgs.nixlore.dev>
References: <53883@nixpkgs.nixlore.dev> <53883.patch.0e17c2b8c01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53883#discussion_r247365257
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5809,6 +5809,8 @@ in
>  
>    tokei = callPackage ../development/tools/misc/tokei { };
>  
> +  toml2nix = (callPackage ../tools/toml2nix { }).toml2nix { };

`../tools/toml2nix` folder is missing in your PR
