From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.dde-launcher: init at 4.6.13
Date: Mon, 24 Jun 2019 17:55:23 +0000
Message-ID: <63675.rc296843167@nixpkgs.nixlore.dev>
In-Reply-To: <63675.patch.1d964892c495@nixpkgs.nixlore.dev>
References: <63675@nixpkgs.nixlore.dev> <63675.patch.1d964892c495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63675#discussion_r296843167
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-launcher/default.nix b/pkgs/desktops/deepin/dde-launcher/default.nix
> @@ -0,0 +1,64 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, cmake, dde-qt-dbus-factory,
> +  deepin, deepin-desktop-schemas, deepin-wallpapers, dtkcore,
> +  dtkwidget, gsettings-qt, qtsvg, qttools, qtx11extras, wrapGAppsHook
> +  }:

```suggestion
}:
```
