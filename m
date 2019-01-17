From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 03:54:57 +0000
Message-ID: <48637.rc248532105@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248506203@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248506203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248532105
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/elementary.nix b/nixos/modules/services/x11/desktop-managers/elementary.nix
> @@ -0,0 +1,212 @@
> [...]
> +        dconf
> +        epiphany
> +        evince
> +        file-roller
> +        geary
> +        gnome-bluetooth
> +        gnome-font-viewer
> +        gnome-menus

I probably also should move some of these so people can exclude geary and such with `removePackagesByName`.
