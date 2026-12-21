From: "Ruixi-rebirth" <Ruixi-rebirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binance: init at 2.6.1
Date: Mon, 21 Dec 2026 15:48:21 +0000
Message-ID: <604289.rc5003852836@nixpkgs.nixlore.dev>
In-Reply-To: <604289.rc5001071801@nixpkgs.nixlore.dev>
References: <604289@nixpkgs.nixlore.dev> <604289.rc5001071801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604289#discussion_r5003852836
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221154821.K9U43fDd7tiP277hEVv6zM8gwTdCkC4Xmrzop-FX39c@z>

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

Done
