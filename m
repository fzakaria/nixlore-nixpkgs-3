From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Mon, 13 May 2019 19:39:40 +0000
Message-ID: <61366.rc283503612@nixpkgs.nixlore.dev>
In-Reply-To: <61366.patch.e645c763b474@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.patch.e645c763b474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r283503612
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-file-manager/default.nix b/pkgs/desktops/deepin/dde-file-manager/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +    xorg.libX11           # build ?
> +    xorg.xorgproto        # build ?
> +    xorg.libxcb           # build ?
> +    xorg.xcbutilwm        # build ?
> +    xorg.xcbutil          # build fedora ?
> +
> +    # run command by QProcess
> +    #deepin-desktop       # fedora

That's a part of this package now (i think).
