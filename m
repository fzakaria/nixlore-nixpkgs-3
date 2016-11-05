From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackage.ppx_import: init at 1.1
Date: Sat, 05 Nov 2016 09:14:12 +0000
Message-ID: <20164.rc86661215@nixpkgs.nixlore.dev>
In-Reply-To: <20164.patch.707a3a734b8c@nixpkgs.nixlore.dev>
References: <20164@nixpkgs.nixlore.dev> <20164.patch.707a3a734b8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20164#discussion_r86661215
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_import/default.nix b/pkgs/development/ocaml-modules/ppx_import/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "1hfvbc81dg58q7kkpn808b3j0xazrqfrr4v71sd1yvmnk71wak6k";
> +  };
> +
> +  hasSharedObjects = true;
> +
> +  buildInputs = [ cppo ounit ppx_deriving opam ];
> +  propagatedBuildInputs = [ ppx_tools result ];
> +

Why are those propagated?
