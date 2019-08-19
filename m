From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xfce4-14: init
Date: Mon, 19 Aug 2019 15:03:12 +0000
Message-ID: <66859.rc315259954@nixpkgs.nixlore.dev>
In-Reply-To: <66859.patch.ae1cb0bdf98a@nixpkgs.nixlore.dev>
References: <66859@nixpkgs.nixlore.dev> <66859.patch.ae1cb0bdf98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66859#discussion_r315259954
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xfce4-14.nix b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
> @@ -0,0 +1,159 @@
> [...]
> +        xfce4-notifyd
> +        xfdesktop
> +      ];
> +
> +    environment.pathsToLink = [
> +      "/share/xfce4"
> +      "/lib/xfce4"
> +      "/share/gtksourceview-3.0"

We should probably move this into a separate module.
