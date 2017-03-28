From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OCaml Package Updates
Date: Tue, 28 Mar 2017 19:13:25 +0000
Message-ID: <24393.rc108512245@nixpkgs.nixlore.dev>
In-Reply-To: <24393.patch.8a9cae65b5c4@nixpkgs.nixlore.dev>
References: <24393@nixpkgs.nixlore.dev> <24393.patch.8a9cae65b5c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24393#discussion_r108512245
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bitstring/default.nix b/pkgs/development/ocaml-modules/bitstring/default.nix
> @@ -1,14 +1,14 @@
> [...]
> +  version = "2.1.0";
> +  src = fetchurl {
> +    url = http://github.com/xguerin/bitstring/archive/v2.1.0.tar.gz;
> +    sha256 = "0miw4banfpmx4kxrckpqr57b1fcmsqdmspyjx6gqjd4kghm4l7xj";
>    };
>  
> -  patches = [ ./camlp4-git.patch ./meta.patch ./srcdir.patch ];
> +  patches = [ ./camlp4-git.patch ];

The `srcdir` patch seems still needed.
