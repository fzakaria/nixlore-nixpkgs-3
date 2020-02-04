From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.parmap: init at 1.1
Date: Tue, 04 Feb 2020 16:16:23 +0000
Message-ID: <79229.rc374771747@nixpkgs.nixlore.dev>
In-Reply-To: <79229.rc374763864@nixpkgs.nixlore.dev>
References: <79229@nixpkgs.nixlore.dev> <79229.rc374763864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79229#discussion_r374771747
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/parmap/default.nix b/pkgs/development/ocaml-modules/parmap/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Library for multicore parallel programming";
> +    homepage = "https://rdicosmo.github.io/parmap";
> +    maintainers = [ maintainers.bcdarwin ];
> +    license = licenses.gpl2;

Indeed, fixed.
