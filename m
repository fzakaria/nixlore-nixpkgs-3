From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cvxpy
Date: Sun, 14 Apr 2019 23:54:32 +0000
Message-ID: <59518.rc275180538@nixpkgs.nixlore.dev>
In-Reply-To: <59518.patch.a95ad69ae1e6@nixpkgs.nixlore.dev>
References: <59518@nixpkgs.nixlore.dev> <59518.patch.a95ad69ae1e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59518#discussion_r275180538
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ecos/default.nix b/pkgs/development/python-modules/ecos/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0n67plhclbsxqi23is8rj62vv3d75nnwzhsmya9jlbpknd10zsc3";
> +  };
> +
> +  meta = {
> +    description = "This is the Python package for ECOS: Embedded Cone Solver.";

remove period from description
