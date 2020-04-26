From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.icecream: init at 2.0.0
Date: Sun, 26 Apr 2020 01:53:40 +0000
Message-ID: <86029.rc415188608@nixpkgs.nixlore.dev>
In-Reply-To: <86029.patch.d50e722bf1e7@nixpkgs.nixlore.dev>
References: <86029@nixpkgs.nixlore.dev> <86029.patch.d50e722bf1e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86029#discussion_r415188608
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7312,6 +7312,10 @@ in {
>  
>    rxv     = callPackage ../development/python-modules/rxv     { };
>  
> +  executing = callPackage ../development/python-modules/executing { };
> +
> +  icecream = callPackage ../development/python-modules/icecream { };

please attempt to sort them :)
