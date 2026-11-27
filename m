From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Fri, 27 Nov 2026 13:44:04 +0000
Message-ID: <582923.rc4720117620@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.b51f20052650@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.b51f20052650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4720117620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127134404.DVEThsg8SUqJXZoweewW4VlNcS_xYLMeZzrM5gzj7uA@z>

> diff --git a/pkgs/development/python-modules/hassette/default.nix b/pkgs/development/python-modules/hassette/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    repo = "hassette";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-EbodQdt9yZZ7HTlnxFbw/Aa+SZ7f6322CSKEKOmyqxQ=";
> +  };
> +
> +  build-system = [ uv-build ];
> +
> +  # nixpkgs ships aiohttp 3.14.3, upstream requires >= 3.14.4.

```suggestion
```
