From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors with fwupd
Date: Thu, 30 Mar 2017 11:12:00 +0000
Message-ID: <24376.c290379867@nixpkgs.nixlore.dev>
In-Reply-To: <24376@nixpkgs.nixlore.dev>
References: <24376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24376#issuecomment-290379867
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in my `configuration.nix`:
```nix
environment.variables =
        { GIO_EXTRA_MODULES = "${pkgs.glib_networking.out}/lib/gio/modules:${pkgs.gnome3.dconf}/lib/gio/modules";
          GSETTINGS_SCHEMA_DIR = "${pkgs.gsettings_desktop_schemas}/share/gsettings-schemas/gsettings-desktop-schemas-3.22.0/glib-2.0/schemas";
        };
```
