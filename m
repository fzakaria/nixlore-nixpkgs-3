From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adding xnd packages: libndtypes, ndtypes, libxnd, xnd, libgumath, gumath
Date: Sun, 03 Feb 2019 13:52:33 +0000
Message-ID: <51151.rc253303042@nixpkgs.nixlore.dev>
In-Reply-To: <51151.rc238377255@nixpkgs.nixlore.dev>
References: <51151@nixpkgs.nixlore.dev> <51151.rc238377255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51151#discussion_r253303042
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xnd/default.nix b/pkgs/development/python-modules/xnd/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    mkdir $out/include
> +    cp python/xnd/*.h $out/include
> +  '';
> +
> +  doCheck = true;

Fixed.
