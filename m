From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Wed, 04 Nov 2026 14:48:36 +0000
Message-ID: <582923.rc4469025324@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.78304c5ac0a1@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.78304c5ac0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4469025324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104144836.m-dYA6HfZbi8WM4nxyVbUN5invzOjYc34E-gzP8orNE@z>

> diff --git a/pkgs/development/python-modules/hassette/default.nix b/pkgs/development/python-modules/hassette/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-6gT4SR6qYS2S8Os8AfvHxppTXrz2RRD6UcpOeZus1og=";
> +  };
> +
> +  build-system = [ uv-build ];
> +
> +  # Upstream allows aiohttp >= 3.14.4, nixpkgs has 3.14.3.

```suggestion
```
