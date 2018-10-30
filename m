From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zstd: init at 1.3.5.1
Date: Tue, 30 Oct 2018 13:44:26 +0000
Message-ID: <49339.rc229310366@nixpkgs.nixlore.dev>
In-Reply-To: <49339.patch.5983aef92915@nixpkgs.nixlore.dev>
References: <49339@nixpkgs.nixlore.dev> <49339.patch.5983aef92915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49339#discussion_r229310366
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zstd/default.nix b/pkgs/development/python-modules/zstd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  patches = [
> +    # make sure tests directory is included
> +    (fetchpatch {
> +      url = "https://github.com/sergey-dryabzhinsky/python-zstd/commit/cbdfbe2477b43e2d527fa4ee5dc960134a051be4.patch";
> +      sha256 = "18ws563nmvx5rnpm1lyzi2379rgbsc614wp2cd5m40k3j21g0sfq";
> +    })
> +  ];

Remove this patch.
