From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parlatype: init at version 1.6-beta
Date: Fri, 15 Mar 2019 02:14:23 +0000
Message-ID: <57593.rc265829461@nixpkgs.nixlore.dev>
In-Reply-To: <57593.patch.01a84c19a0ec@nixpkgs.nixlore.dev>
References: <57593@nixpkgs.nixlore.dev> <57593.patch.01a84c19a0ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57593#discussion_r265829461
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/parlatype/default.nix b/pkgs/applications/audio/parlatype/default.nix
> @@ -0,0 +1,69 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, meson, gnome3, at-spi2-core, dbus, gst_all_1, sphinxbase, pocketsphinx, ninja, gettext, appstream-glib, python3, glib, gobject-introspection, gsettings-desktop-schemas, itstool, wrapGAppsHook, makeWrapper, hicolor-icon-theme }:
> +
> +stdenv.mkDerivation rec {
> +  name = "parlatype-${version}";
> +  version = "v1.6-beta";

```suggestion
  version = "1.6-beta";
```

It is not typical to add the 'v' prefix to a version.
