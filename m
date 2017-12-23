From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add csfml package
Date: Sat, 23 Dec 2017 07:41:47 +0000
Message-ID: <33000.rc158578357@nixpkgs.nixlore.dev>
In-Reply-To: <33000.patch.e9cd3c62c1e2@nixpkgs.nixlore.dev>
References: <33000@nixpkgs.nixlore.dev> <33000.patch.e9cd3c62c1e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33000#discussion_r158578357
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10826,6 +10826,7 @@ with pkgs;
>    simp_le = callPackage ../tools/admin/simp_le { };
>  
>    sfml = callPackage ../development/libraries/sfml { };
> +  csfml = callPackage ../development/libraries/csfml { };

The alphabetical order is usually preferred.
