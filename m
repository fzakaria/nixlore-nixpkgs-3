From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: init at 0.8.1
Date: Sun, 13 Nov 2016 19:46:23 +0000
Message-ID: <20386.rc87719804@nixpkgs.nixlore.dev>
In-Reply-To: <20386.patch.c41b62668de3@nixpkgs.nixlore.dev>
References: <20386@nixpkgs.nixlore.dev> <20386.patch.c41b62668de3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20386#discussion_r87719804
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13615,6 +13615,8 @@ in
>  
>    lyx = callPackage ../applications/misc/lyx { };
>  
> +  inherit (pythonPackages) magic-wormhole;

Python applications should not be in `python-packages.nix`.
