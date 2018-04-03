From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix gnome-shell-extensions-3.28.0
Date: Tue, 03 Apr 2018 13:59:31 +0000
Message-ID: <38390.rc178833463@nixpkgs.nixlore.dev>
In-Reply-To: <38390.patch.7f3e2f62c1ca@nixpkgs.nixlore.dev>
References: <38390@nixpkgs.nixlore.dev> <38390.patch.7f3e2f62c1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38390#discussion_r178833463
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-tweaks/default.nix b/pkgs/desktops/gnome-3/misc/gnome-tweaks/default.nix
> @@ -23,7 +23,7 @@ in stdenv.mkDerivation rec {
>      libnotify gnome3.gnome-shell python3Packages.pygobject3
>      libsoup gnome3.gnome-settings-daemon gnome3.nautilus
>      gnome3.mutter gnome3.gnome-desktop gobjectIntrospection
> -    gnome3.nautilus
> +    gnome3.nautilus gnome3.gnome-shell-extensions

Could you add comment that it is needed for schemas from the theme extension?
