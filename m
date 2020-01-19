From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Sun, 19 Jan 2020 21:13:34 +0000
Message-ID: <75680.rc368323311@nixpkgs.nixlore.dev>
In-Reply-To: <75680.rc364016149@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev> <75680.rc364016149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#discussion_r368323311
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    dbus-glib
> +
> +    # bindings
> +    # (python3.withPackages (pp: with pp; [ setproctitle pygobject3 pycairo ]))
> +    gnome3.caribou
> +    keybinder3
> +    upower
> +    xapps

Ok, should be done so far. All the apps use wrapGAppsHook
