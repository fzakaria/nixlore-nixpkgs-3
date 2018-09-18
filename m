From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.plyplus: init at 0.7.5
Date: Tue, 18 Sep 2018 17:23:57 +0000
Message-ID: <46845.rc218522602@nixpkgs.nixlore.dev>
In-Reply-To: <46845.patch.c3668db8241c@nixpkgs.nixlore.dev>
References: <46845@nixpkgs.nixlore.dev> <46845.patch.c3668db8241c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46845#discussion_r218522602
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8766,6 +8766,8 @@ in {
>  
>    ply = callPackage ../development/python-modules/ply { };
>  
> +  PlyPlus = callPackage ../development/python-modules/PlyPlus { };

lowercase attribute name
