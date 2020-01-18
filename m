From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Sat, 18 Jan 2020 13:04:32 +0000
Message-ID: <75680.rc368226030@nixpkgs.nixlore.dev>
In-Reply-To: <75680.rc364016149@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev> <75680.rc364016149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#discussion_r368226030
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

Should I keep them? Is there a way to just add them into the typelib path?
