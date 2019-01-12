From: "sboehler" <sboehler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Digikam has no export plugins available
Date: Sat, 12 Jan 2019 23:30:43 +0000
Message-ID: <25424.c453789175@nixpkgs.nixlore.dev>
In-Reply-To: <25424@nixpkgs.nixlore.dev>
References: <25424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25424#issuecomment-453789175
X-GitHub-Login: sboehler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos-unstable (eebd1a92637) with Gnome on Wayland:
- `digikam` has no export plugins
- `XDG_DATA_DIRS="$(nix-build '<nixpkgs>' -A pkgs.libsForQt5.libkipi)/share:$XDG_DATA_DIRS" digikam` works fine: export plugins are available
