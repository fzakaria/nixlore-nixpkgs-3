From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome3: split up
Date: Mon, 26 Aug 2019 00:20:24 +0000
Message-ID: <67466.rc317421698@nixpkgs.nixlore.dev>
In-Reply-To: <67466.rc317420107@nixpkgs.nixlore.dev>
References: <67466@nixpkgs.nixlore.dev> <67466.rc317420107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67466#discussion_r317421698
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -186,73 +148,170 @@ in {
> [...]
> +        gnome-bluetooth
> +        gnome-control-center
> +        gnome-getting-started-docs
> +        gnome-shell
> +        gnome-shell-extensions
> +        gnome-themes-extra
> +        gnome-user-docs
> +        pkgs.desktop-file-utils

No it adds it :+1:
