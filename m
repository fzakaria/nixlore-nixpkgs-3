From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] New dask-jobqueue 0.3.0, docrep 0.2.3. Updated distributed 1.15.1 -> 1.22.1
Date: Tue, 07 Aug 2018 21:47:42 +0000
Message-ID: <44637.rc208396419@nixpkgs.nixlore.dev>
In-Reply-To: <44637.patch.a4fb47b2d3f2@nixpkgs.nixlore.dev>
References: <44637@nixpkgs.nixlore.dev> <44637.patch.a4fb47b2d3f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44637#discussion_r208396419
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1979,17 +1983,17 @@ in {
>    distributed = buildPythonPackage rec {
>  
>      name = "distributed-${version}";
> -    version = "1.15.1";
> +    version = "1.22.1";
>  
>      src = pkgs.fetchurl {

`fetchPypi`
