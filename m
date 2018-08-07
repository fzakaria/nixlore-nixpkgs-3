From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] New dask-jobqueue 0.3.0, docrep 0.2.3. Updated distributed 1.15.1 -> 1.22.1
Date: Tue, 07 Aug 2018 21:49:03 +0000
Message-ID: <44637.rc208396702@nixpkgs.nixlore.dev>
In-Reply-To: <44637.patch.a4fb47b2d3f2@nixpkgs.nixlore.dev>
References: <44637@nixpkgs.nixlore.dev> <44637.patch.a4fb47b2d3f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44637#discussion_r208396702
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1979,17 +1983,17 @@ in {
> [...]
>  
>      src = pkgs.fetchurl {
>        url = "mirror://pypi/d/distributed/${name}.tar.gz";
> -      sha256 = "037a07sdf2ch1d360nqwqz3b4ld8msydng7mw4i5s902v7xr05l6";
> +      sha256 = "eefdd511912a001077bf1e00e2c3989dcfa853d68d14a8cd5b688c6175389e3a";
>      };
>  
>      buildInputs = with self; [ pytest docutils ];

`checkInputs`
