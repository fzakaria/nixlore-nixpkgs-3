From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 12:38:16 +0000
Message-ID: <48637.rc248653644@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248513455@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248513455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248653644
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/apps/switchboard-plugs/pantheon-shell/backgrounds.patch b/pkgs/desktops/elementary/apps/switchboard-plugs/pantheon-shell/backgrounds.patch
> @@ -0,0 +1,26 @@
> [...]
> +--- a/src/Views/Wallpaper.vala
> ++++ b/src/Views/Wallpaper.vala
> +@@ -38,7 +38,7 @@ public class Wallpaper : Gtk.Grid {
> +         FileAttribute.THUMBNAIL_IS_VALID
> +     };
> +
> +-    const string SYSTEM_BACKGROUNDS_PATH = "/usr/share/backgrounds";
> ++    const string SYSTEM_BACKGROUNDS_PATH = "/run/current-system/sw/share/backgrounds";

Opened a little issue really quick https://github.com/elementary/switchboard-plug-pantheon-shell/issues/166

Should be easy enough that anyone could prance by and introduce the improvement.
