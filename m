From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Sun, 18 Nov 2018 22:11:20 +0000
Message-ID: <48637.rc234464429@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc234461904@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc234461904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r234464429
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/elementary.nix b/nixos/modules/services/x11/desktop-managers/elementary.nix
> @@ -0,0 +1,230 @@
> [...]
> +      ++ (with pkgs;
> +      [
> +        adwaita-qt
> +        desktop-file-utils
> +        glib
> +        glib-networking
> +        gtk3.out
> +        gvfs

Yep that sounds right.
