From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binance: init at 2.6.1
Date: Mon, 21 Dec 2026 12:26:02 +0000
Message-ID: <604289.rc5001071801@nixpkgs.nixlore.dev>
In-Reply-To: <604289.patch.b049bcc4bc80@nixpkgs.nixlore.dev>
References: <604289@nixpkgs.nixlore.dev> <604289.patch.b049bcc4bc80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604289#discussion_r5001071801
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221122602.CXXPwKDa8hav0kZYy33dFtzn5BaVUkGKF6q1394livQ@z>

> diff --git a/pkgs/by-name/bi/binance/package.nix b/pkgs/by-name/bi/binance/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +        ]
> +      }" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +      --add-flags ${lib.escapeShellArg commandLineArgs}
> +  '';
> +
> +  meta = {
> +    description = "Binance Desktop Application";

```suggestion
    description = "Binance desktop application";
```
