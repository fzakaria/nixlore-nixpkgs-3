From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moonfin: init at 3.2.0
Date: Tue, 22 Dec 2026 16:51:08 +0000
Message-ID: <579675.rc5020700409@nixpkgs.nixlore.dev>
In-Reply-To: <579675.patch.675f2d2b4304@nixpkgs.nixlore.dev>
References: <579675@nixpkgs.nixlore.dev> <579675.patch.675f2d2b4304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579675#discussion_r5020700409
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222165108.vLMe6hy-nimE5hE_QFX47eF-MnflXjjXZ9ntQOm97cA@z>

> diff --git a/pkgs/by-name/mo/moonfin/package.nix b/pkgs/by-name/mo/moonfin/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +      }
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Jellyfin & Emby media client";
> +    homepage = "https://github.com/Moonfin-Client/Moonfin-Core";
> +    changelog = "https://github.com/Moonfin-Client/Moonfin-Core/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/Moonfin-Client/Moonfin-Core/releases/tag/${finalAttrs.src.tag}";
```
