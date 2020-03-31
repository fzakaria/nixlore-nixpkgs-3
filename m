From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-5,kde,kde-frameworks: update
Date: Tue, 31 Mar 2020 10:20:35 +0000
Message-ID: <83435.rc400801518@nixpkgs.nixlore.dev>
In-Reply-To: <83435.patch.31018242a426@nixpkgs.nixlore.dev>
References: <83435@nixpkgs.nixlore.dev> <83435.patch.31018242a426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83435#discussion_r400801518
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kde-gtk-config/default.nix b/pkgs/desktops/plasma-5/kde-gtk-config/default.nix
> @@ -13,7 +13,6 @@ mkDerivation {
>      ki18n kio glib gtk2 gtk3 karchive kcmutils kconfigwidgets kiconthemes
>      knewstuff gsettings-desktop-schemas
>    ];
> -  patches = [ ./patches/follow-symlinks.patch ./patches/gsettings.patch ];

These patches are essential; where did they go?
