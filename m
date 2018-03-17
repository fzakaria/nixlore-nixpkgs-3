From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Add Rtree library
Date: Sat, 17 Mar 2018 10:49:05 +0000
Message-ID: <36760.rc175254640@nixpkgs.nixlore.dev>
In-Reply-To: <36760.patch.6bc47476b947@nixpkgs.nixlore.dev>
References: <36760@nixpkgs.nixlore.dev> <36760.patch.6bc47476b947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36760#discussion_r175254640
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Rtree/default.nix b/pkgs/development/python-modules/Rtree/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "Rtree";
> +  version = "0.8.3";
> +  name = "${pname}-${version}";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = null;
> +  };
> +  doCheck = false; # appears to be broken

More detail please. Did you try fixing the failures?
