From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-settings-daemon: init
Date: Fri, 01 Mar 2019 19:56:22 +0000
Message-ID: <56562.rc261738366@nixpkgs.nixlore.dev>
In-Reply-To: <56562.rc261736526@nixpkgs.nixlore.dev>
References: <56562@nixpkgs.nixlore.dev> <56562.rc261736526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56562#discussion_r261738366
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix b/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +      enable = mkEnableOption "GNOME Settings Daemon.";
> +
> +      # They're many forks of gnome-settings-daemon
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.gnome3.gnome-settings-daemon;
> +        description = "Which settings daemon to use.";

Thanks.
