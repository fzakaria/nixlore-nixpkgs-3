From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gupnp-tools does not build
Date: Sun, 13 Dec 2015 20:08:13 +0000
Message-ID: <11690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11690
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to check out gupnp-tools, but the build fails with:

```
configure: error: Package requirements (gnome-icon-theme >= 2.20) were not met:

No package 'gnome-icon-theme' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables GNOME_ICON_THEME_CFLAGS
and GNOME_ICON_THEME_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
```

This happens on unstable channel (nixos-16.03pre73316.93d8671) and on master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11690
