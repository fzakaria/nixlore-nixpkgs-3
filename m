From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Mon, 18 Mar 2019 22:18:58 +0000
Message-ID: <57027.rc266664514@nixpkgs.nixlore.dev>
In-Reply-To: <57027.rc266478398@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.rc266478398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r266664514
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-tweaks/default.nix b/pkgs/desktops/gnome-3/misc/gnome-tweaks/default.nix
> @@ -5,13 +5,13 @@
>  
>  let
>    pname = "gnome-tweaks";

Looks like they detect things properly
https://gitlab.gnome.org/GNOME/gnome-tweaks/blob/master/gtweak/tweaks/tweak_group_appearance.py#L38
https://gitlab.gnome.org/GNOME/gnome-tweaks/blob/master/gtweak/utils.py#L114

Don't think we'll have a problem putting it in `buildInputs`.
