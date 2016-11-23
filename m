From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.alcotest: 0.4.5 -> 0.7.2
Date: Wed, 23 Nov 2016 08:34:26 +0000
Message-ID: <20404.rc89271893@nixpkgs.nixlore.dev>
In-Reply-To: <20404.rc87835925@nixpkgs.nixlore.dev>
References: <20404@nixpkgs.nixlore.dev> <20404.rc87835925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20404#discussion_r89271893
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/fmt/default.nix b/pkgs/development/ocaml-modules/fmt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  buildInputs = [ ocaml findlib ocamlbuild opam topkg cmdliner ];
> +
> +  inherit (topkg) buildPhase;
> +
> +  createFindlibDestdir = true;
> +
> +  installPhase = ''

This seems possible. I will give it a try.
