From: "cgevans" <cgevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libwacom: 1.1 -> 1.3
Date: Sun, 12 Apr 2020 19:23:35 +0000
Message-ID: <85051.rc407241621@nixpkgs.nixlore.dev>
In-Reply-To: <85051.rc407238702@nixpkgs.nixlore.dev>
References: <85051@nixpkgs.nixlore.dev> <85051.rc407238702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85051#discussion_r407241621
X-GitHub-Login: cgevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwacom/default.nix b/pkgs/development/libraries/libwacom/default.nix
> @@ -1,21 +1,21 @@
> [...]
>      repo = "libwacom";
>      rev = "libwacom-${version}";
> -    sha256 = "037vnyfg7nim6h3f4m04w6a9pr6hi04df14qpys580kf5xnf87nz";
> +    sha256 = "12g8jb67wj6sgg9ar2w8kkw1m1431rn9nd0j64qkrd3vy9g4l0hk";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig meson ninja ];
> +  nativeBuildInputs = [ pkgconfig meson ninja cmake doxygen ];

Just tried without it, and it does work without cmake; thanks.
