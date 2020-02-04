From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.parmap: init at 1.1
Date: Tue, 04 Feb 2020 16:10:51 +0000
Message-ID: <79229.rc374768294@nixpkgs.nixlore.dev>
In-Reply-To: <79229.patch.ce443cc12383@nixpkgs.nixlore.dev>
References: <79229@nixpkgs.nixlore.dev> <79229.patch.ce443cc12383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79229#discussion_r374768294
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/parmap/default.nix b/pkgs/development/ocaml-modules/parmap/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "rdicosmo";
> +    repo   = pname;
> +    rev    = version;
> +    sha256 = "0xpy2012i8ckpii4cqxwcr5v7d4719md7y6rfdqyv2xy8nq0qhrf";
> +  };

Please use the release archive from <https://github.com/rdicosmo/parmap/releases/download/1.1/parmap-1.1.tbz>. It has correct version information.
