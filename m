From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sumo: init at 1.0.9 ( And other packages that sumo depends on)
Date: Thu, 12 Jul 2018 07:01:18 +0000
Message-ID: <43260.rc201927889@nixpkgs.nixlore.dev>
In-Reply-To: <43260.patch.6ee997a5ff77@nixpkgs.nixlore.dev>
References: <43260@nixpkgs.nixlore.dev> <43260.patch.6ee997a5ff77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43260#discussion_r201927889
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sumo/default.nix b/pkgs/development/python-modules/sumo/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1zw86qp9ycw2k0anw6pzvwgd3zds0z2cwy0s663zhiv9mnb5hx1n";
> +  };
> +
> +  propagatedBuildInputs = [ numpy scipy spglib pymatgen h5py matplotlib seekpath phonopy ];
> +  
> +  meta = with stdenv.lib; {
> +    description = "Toolkit for plotting and analysis of ab initio solid-state calculation data.";

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
