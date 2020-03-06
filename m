From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idrisPackages: add tf-random package
Date: Fri, 06 Mar 2020 11:03:31 +0000
Message-ID: <81813.rc388842216@nixpkgs.nixlore.dev>
In-Reply-To: <81813.patch.620f3c6cf7b3@nixpkgs.nixlore.dev>
References: <81813@nixpkgs.nixlore.dev> <81813.patch.620f3c6cf7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81813#discussion_r388842216
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/tfrandom.nix b/pkgs/development/idris-modules/tfrandom.nix
> @@ -0,0 +1,21 @@
> [...]
> +    repo = "idris-tf-random";
> +    rev = "202aac3b96757e8247f6e26945329d90dd668aed";
> +    sha256 = "1z8pyrsm1kdsspcs3h96k38h44ss0mv39lcz7xvwg8ickys3kqxl";
> +  };
> +
> +  meta = {
> +    description = "Port of Haskell tf-random";
> +    homepage = "https://github.com/david-christiansen/idris-tf-random";

License missing, also if you want you can add yourself as a maintainer (see how other packages declare meta)
