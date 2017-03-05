From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: init at 2.1.0
Date: Sun, 05 Mar 2017 10:43:47 +0000
Message-ID: <23459.rc104309622@nixpkgs.nixlore.dev>
In-Reply-To: <23459.patch.0aa29fa4d8a8@nixpkgs.nixlore.dev>
References: <23459@nixpkgs.nixlore.dev> <23459.patch.0aa29fa4d8a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23459#discussion_r104309622
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -0,0 +1,69 @@
> +{stdenv, lib, libXcomposite, libgnome_keyring, makeWrapper, udev, curl, fetchurl, libXfixes, atk, gtk2, libXrender, pango, gnome2, cairo, freetype, fontconfig, libX11, libXi, libXext, libXcursor, glib, libXScrnSaver, libxkbfile, libXtst, nss, nspr, cups, alsaLib, expat , gdk_pixbuf, libXdamage, libXrandr, dbus}:

Please wrap overlong lines using the following style:

```
{ stdenv, .......
, foo, .....
}:
```

EDIT: semicolon -> colon typo
