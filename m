From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: init at 1.12.0
Date: Thu, 24 Oct 2019 11:36:39 +0000
Message-ID: <68628.rc338523207@nixpkgs.nixlore.dev>
In-Reply-To: <68628.patch.5e9fcaf48068@nixpkgs.nixlore.dev>
References: <68628@nixpkgs.nixlore.dev> <68628.patch.5e9fcaf48068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68628#discussion_r338523207
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mapproxy/default.nix b/pkgs/applications/misc/mapproxy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    pyyaml
> +    python3Packages.pyproj
> +    shapely
> +    gdal
> +    lxml
> +  ];
> +
> +  doCheck = false;

why disabled?
