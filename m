From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Thu, 07 Feb 2019 10:51:11 +0000
Message-ID: <55358.rc254631432@nixpkgs.nixlore.dev>
In-Reply-To: <55358.patch.5b095f6fea2c@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev> <55358.patch.5b095f6fea2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#discussion_r254631432
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/spai/default.nix b/pkgs/development/libraries/science/math/spai/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cp lib/libspai.a $out/lib
> +  '';
> +
> +  meta = {
> +    description = "Sparse approximate inverse preconditioner";
> +    homepage = https://bitbucket.org/petsc/pkg-spai;
> +    platforms = stdenv.lib.platforms.all;
> +    license = lib.licenses.unfree;

`stdenv.lib` for both license and maintainers.
