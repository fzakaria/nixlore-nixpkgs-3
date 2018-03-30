From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hdbscan: init at 0.8.12
Date: Fri, 30 Mar 2018 15:42:12 +0000
Message-ID: <37762.rc178314428@nixpkgs.nixlore.dev>
In-Reply-To: <37762.r108360970@nixpkgs.nixlore.dev>
References: <37762@nixpkgs.nixlore.dev> <37762.r108360970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37762#discussion_r178314428
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdbscan-with-cosine-distance/default.nix b/pkgs/development/python-modules/hdbscan-with-cosine-distance/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  # No tests in archive
> +  doCheck = false;
> +   
> +  propagatedBuildInputs = [ cython numpy scipy scikitlearn ];
> +
> +  meta = with lib; {
> +    description = "HDBSCAN - Hierarchical Density-Based Spatial Clustering of Applications with Noise. HDBSCAN is a clustering algorithm with a scikit-learn compatible API; it doesn't require defining the number of clusters sought, and fares well with oddly shaped clusters.";

This is to long, might be used as `longDescription`. Please have a look at https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.
