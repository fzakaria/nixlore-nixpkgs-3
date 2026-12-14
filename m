From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weavon: init at 0.3.1
Date: Mon, 14 Dec 2026 16:15:14 +0000
Message-ID: <602159.rc4916159557@nixpkgs.nixlore.dev>
In-Reply-To: <602159.patch.1654595581a0@nixpkgs.nixlore.dev>
References: <602159@nixpkgs.nixlore.dev> <602159.patch.1654595581a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602159#discussion_r4916159557
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214161514.J4eFwnEyFdIAVcvcVXIvmIbCm9G0PyEttA_jx9u-uXs@z>

> diff --git a/pkgs/by-name/we/weavon/package.nix b/pkgs/by-name/we/weavon/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  cargoHash = "sha256-bN9hqzqZ2B6GrTUAe1hleY52cZIOqv6JtAU8wveXlNE=";
> +
> +  cargoBuildFlags = [
> +    "--package"
> +    "weavon-cli"
> +  ];
> +
> +  cargoTestFlags = finalAttrs.cargoBuildFlags ++ [

Is this necessary
