From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/river: init; nixos/river-classic: river -> river-classic
Date: Sun, 27 Dec 2026 18:55:59 +0000
Message-ID: <602184.rc5067938646@nixpkgs.nixlore.dev>
In-Reply-To: <602184.rc5067878453@nixpkgs.nixlore.dev>
References: <602184@nixpkgs.nixlore.dev> <602184.rc5067878453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602184#discussion_r5067938646
X-GitHub-Login: evanwporter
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

The river classic module is just a rename. No other changes have been made including to the maintainer list.
