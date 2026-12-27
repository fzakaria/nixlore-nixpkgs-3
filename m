From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rasterio: 1.5.1 -> 1.5.2
Date: Sun, 27 Dec 2026 23:15:10 +0000
Message-ID: <606217.rc5068996837@nixpkgs.nixlore.dev>
In-Reply-To: <606217.patch.95a4c7529d95@nixpkgs.nixlore.dev>
References: <606217@nixpkgs.nixlore.dev> <606217.patch.95a4c7529d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606217#discussion_r5068996837
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -38,19 +38,19 @@
> [...]
>      tag = version;
> -    hash = "sha256-sg7c18+Gd6KObPQS7h9Jwj5iXUx5Cz1lcKSRERDMdL0=";
> +    hash = "sha256-FqHGsHnGgckYHmCg9ZTpvxEEC2hq8LmYeLAG0c3ZuvE=";
>    };
> 
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace-fail "cython>=3.1,<=3.2" cython

Please use the new `pythonRelaxBuildSystem`
