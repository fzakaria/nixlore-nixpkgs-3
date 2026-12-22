From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moonfin: init at 3.2.0
Date: Tue, 22 Dec 2026 14:41:02 +0000
Message-ID: <579675.rc5018874340@nixpkgs.nixlore.dev>
In-Reply-To: <579675.patch.675f2d2b4304@nixpkgs.nixlore.dev>
References: <579675@nixpkgs.nixlore.dev> <579675.patch.675f2d2b4304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579675#discussion_r5018874340
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222144102._UzTNfmuuzzxFxWwZEeoHgVwEN0oJsQxJKXExfn2nnk@z>

> diff --git a/pkgs/by-name/mo/moonfin/package.nix b/pkgs/by-name/mo/moonfin/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Jellyfin & Emby media client";
> +    homepage = "https://github.com/Moonfin-Client/Moonfin-Core";
> +    changelog = "https://github.com/Moonfin-Client/Moonfin-Core/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl2Plus;

```suggestion
    license = lib.licenses.gpl3Plus;
```

Moonfin license is GPL3: https://github.com/Moonfin-Client/Moonfin-Core/blob/main/LICENSE
