From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_flatpak:_1.4.2_=E2=86=92_1.6.1?=
Date: Sun, 09 Feb 2020 20:20:32 +0000
Message-ID: <79416.rc376812185@nixpkgs.nixlore.dev>
In-Reply-To: <79416.patch.102fa4aaec93@nixpkgs.nixlore.dev>
References: <79416@nixpkgs.nixlore.dev> <79416.patch.102fa4aaec93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79416#discussion_r376812185
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/malcontent/default.nix b/pkgs/development/libraries/malcontent/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    ninja
> +    pkgconfig
> +    gobject-introspection
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    glib

`Requires: gio-2.0 >=  2.44, glib-2.0 >=  2.54.2, gobject-2.0 >=  2.54`
