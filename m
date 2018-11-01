From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 01 Nov 2018 20:54:37 +0000
Message-ID: <48637.rc230194722@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r230194722
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/elementary.nix b/nixos/modules/services/x11/desktop-managers/elementary.nix
> @@ -0,0 +1,230 @@
> [...]
> +        gvfs
> +        hicolor-icon-theme
> +        lightlocker
> +        plank
> +        qgnomeplatform
> +        shared-mime-info
> +        xdg-user-dirs
> +        xfce4-13.tumbler

This is a dbus thumbnail service from xfce. Should this have a NixOS module?
It's needed by `switchboard-plug-pantheon-shell` and I think anywhere else they use thumbnails.
