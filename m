From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome3: split up
Date: Sun, 25 Aug 2019 23:40:05 +0000
Message-ID: <67466.rc317419819@nixpkgs.nixlore.dev>
In-Reply-To: <67466.patch.70e506cf7ca2@nixpkgs.nixlore.dev>
References: <67466@nixpkgs.nixlore.dev> <67466.patch.70e506cf7ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67466#discussion_r317419819
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -186,73 +148,170 @@ in {
> [...]
> +      services.colord.enable = mkDefault true;
> +      services.gnome3.glib-networking.enable = true;
> +      services.gnome3.gnome-keyring.enable = true;
> +      services.gnome3.gnome-remote-desktop.enable = mkDefault true;
> +      services.gnome3.gnome-settings-daemon.enable = true;
> +      services.gnome3.gnome-user-share.enable = mkDefault true;
> +      services.gnome3.rygel.enable = mkDefault true;
> +      services.gnome3.sushi.enable = mkDefault true;

⚠️ Is not this a thumbnailer used solely by Nautilus?
