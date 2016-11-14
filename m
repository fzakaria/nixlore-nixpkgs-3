From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: init at 0.8.1
Date: Mon, 14 Nov 2016 20:18:05 +0000
Message-ID: <20386.rc87883824@nixpkgs.nixlore.dev>
In-Reply-To: <20386.rc87719804@nixpkgs.nixlore.dev>
References: <20386@nixpkgs.nixlore.dev> <20386.rc87719804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20386#discussion_r87883824
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13615,6 +13615,8 @@ in
>  
>    lyx = callPackage ../applications/misc/lyx { };
>  
> +  inherit (pythonPackages) magic-wormhole;

Isn't this what allows people to just run `nix-env -iA nixpkgs.magic-wormhole`, instead of `nixpkgs.python27Packages.magic-wormhole`?
