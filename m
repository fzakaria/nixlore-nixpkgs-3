From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.gnuplot:_0.5.3_=E2=86=92_0.7?=
Date: Thu, 26 Mar 2020 04:39:55 +0000
Message-ID: <83402.rc398313993@nixpkgs.nixlore.dev>
In-Reply-To: <83402.patch.bb1a032a7136@nixpkgs.nixlore.dev>
References: <83402@nixpkgs.nixlore.dev> <83402.patch.bb1a032a7136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83402#discussion_r398313993
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-r/default.nix b/pkgs/development/ocaml-modules/ocaml-r/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  buildInputs = [ configurator pkg-config R stdio ];
> +
> +  meta = {
> +    description = "OCaml bindings for the R interpreter";
> +    inherit (src.meta) homepage;
> +    license = lib.licenses.gpl3;
> +  };

Feel free to add me as maintainer if you want.
