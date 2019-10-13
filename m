From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Theming options for Gtk and Qt
Date: Sun, 13 Oct 2019 19:38:26 +0000
Message-ID: <71079.rc334292919@nixpkgs.nixlore.dev>
In-Reply-To: <71079@nixpkgs.nixlore.dev>
References: <71079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71079#discussion_r334292919
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -169,6 +169,14 @@ with lib;
>      # KDE Plasma 5
>      (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "kde5" ] [ "services" "xserver" "desktopManager" "plasma5" ])
> 
> +    # Qt
> +    (mkRemovedOptionModule [ "qt5" "style" ] "Please use <option>qt5.theme</option> instead.")

but it seems qt ubiquitously refers to them as styles?
