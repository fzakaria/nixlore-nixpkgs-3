From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/river: init; nixos/river-classic: river -> river-classic
Date: Sun, 27 Dec 2026 18:41:41 +0000
Message-ID: <602184.rc5067878453@nixpkgs.nixlore.dev>
In-Reply-To: <602184.patch.88c753ef9edb@nixpkgs.nixlore.dev>
References: <602184@nixpkgs.nixlore.dev> <602184.patch.88c753ef9edb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602184#discussion_r5067878453
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/river-classic.nix b/nixos/modules/programs/wayland/river-classic.nix
> @@ -0,0 +1,98 @@
> [...]
> +      (import ./wayland-session.nix {
> +        inherit lib pkgs;
> +        enableXWayland = cfg.xwayland.enable;
> +      })
> +    ]
> +  );
> +
> +  meta.maintainers = with lib.maintainers; [ GaetanLepage ];

I'm out of the loop, but has @GaetanLepage expressed a willingness to keep up with this new module for river classic? If not, I'm not sure their name should be on the maintainers list.
