From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adding xnd packages: libndtypes, ndtypes, libxnd, xnd, libgumath, gumath
Date: Sun, 02 Dec 2018 22:47:55 +0000
Message-ID: <51151.rc238118523@nixpkgs.nixlore.dev>
In-Reply-To: <51151.patch.eb36c3f28c26@nixpkgs.nixlore.dev>
References: <51151@nixpkgs.nixlore.dev> <51151.patch.eb36c3f28c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51151#discussion_r238118523
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgumath/default.nix b/pkgs/development/libraries/libgumath/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Library supporting function dispatch on general data containers. C base and Python wrapper";
> +    homepage = https://xnd.io/;
> +    license = licenses.bsd3;

Do you mind adding yourself as a maintainer here?
