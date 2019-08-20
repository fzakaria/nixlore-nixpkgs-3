From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-characters: correct entry point
Date: Tue, 20 Aug 2019 20:12:17 +0000
Message-ID: <67110.rc315881245@nixpkgs.nixlore.dev>
In-Reply-To: <67110.patch.422d20e4f11d@nixpkgs.nixlore.dev>
References: <67110@nixpkgs.nixlore.dev> <67110.patch.422d20e4f11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67110#discussion_r315881245
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-characters/default.nix b/pkgs/desktops/gnome-3/apps/gnome-characters/default.nix
> @@ -1,39 +1,80 @@
> [...]
> +  ];
> +
> +
> +  buildInputs = [
> +    adwaita-icon-theme
> +    gjs
> +    glib
> +    gnome-desktop # for typelib

@jtojnar Like this right?
