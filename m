From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-menus: init at 4.4.0
Date: Tue, 21 Jan 2020 00:37:32 +0000
Message-ID: <78121.rc368767732@nixpkgs.nixlore.dev>
In-Reply-To: <78121.patch.3a06e5f7669c@nixpkgs.nixlore.dev>
References: <78121@nixpkgs.nixlore.dev> <78121.patch.3a06e5f7669c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78121#discussion_r368767732
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, gobject-introspection
> +, meson
> +, ninja
> +, pkgconfig
> +, stdenv
> +, wrapGAppsHook
> +, libxml2
> +, cmake

aren't used
