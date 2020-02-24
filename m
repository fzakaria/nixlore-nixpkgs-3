From: "brettlyons" <brettlyons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cozette: Init at 1.5.1
Date: Mon, 24 Feb 2020 18:44:06 +0000
Message-ID: <80913.rc383444558@nixpkgs.nixlore.dev>
In-Reply-To: <80913.rc383430858@nixpkgs.nixlore.dev>
References: <80913@nixpkgs.nixlore.dev> <80913.rc383430858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80913#discussion_r383444558
X-GitHub-Login: brettlyons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +let
> +  version = "1.5.1";
> +  releaseUrl =
> +    "https://github.com/slavfox/Cozette/releases/download/v.${version}";
> +in stdenv.mkDerivation rec {
> +  inherit version;
> +  pname = "Cozette";

And that's it, afict.
