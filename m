From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix cross compiling
Date: Sat, 19 Dec 2026 05:10:18 +0000
Message-ID: <603495.rc4986328905@nixpkgs.nixlore.dev>
In-Reply-To: <603495.rc4967210283@nixpkgs.nixlore.dev>
References: <603495@nixpkgs.nixlore.dev> <603495.rc4967210283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603495#discussion_r4986328905
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -43,6 +43,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      pkg-config
>    ];
>  
> +  depsBuildBuild = [
> +    pkg-config
> +    openssl

@SuperSandro2000 should we move forward?
