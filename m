From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.npy: init at unstable-2019-04-02
Date: Mon, 10 Feb 2020 20:50:55 +0000
Message-ID: <77000.rc377308781@nixpkgs.nixlore.dev>
In-Reply-To: <77000.patch.6f3f103fe7cc@nixpkgs.nixlore.dev>
References: <77000@nixpkgs.nixlore.dev> <77000.patch.6f3f103fe7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77000#discussion_r377308781
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/npy/default.nix b/pkgs/development/ocaml-modules/npy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  propagatedBuildInputs = [ camlzip ];
> +  checkInputs = [ numpy ];
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    inherit (src.meta) homepage;
> +    description = "Ocaml implementation of the Npy format spec";

OCaml is usually spelled with a capital C.
