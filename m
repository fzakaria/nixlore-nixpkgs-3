From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.geopandas: init at 0.3.0
Date: Sun, 03 Sep 2017 21:21:05 +0000
Message-ID: <28953.rc136726609@nixpkgs.nixlore.dev>
In-Reply-To: <28953.patch.1dbe68a5e8d5@nixpkgs.nixlore.dev>
References: <28953@nixpkgs.nixlore.dev> <28953.patch.1dbe68a5e8d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28953#discussion_r136726609
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    pandas
> +    shapely
> +    fiona
> +    descartes
> +    pyproj
> +  ];
> +
> +  meta = {

Did you want to add yourself as maintainer for all these packages?
