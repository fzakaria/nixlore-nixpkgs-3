From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename several GNOME3 options
Date: Thu, 08 Aug 2019 00:59:11 +0000
Message-ID: <66302.c519321700@nixpkgs.nixlore.dev>
In-Reply-To: <66302@nixpkgs.nixlore.dev>
References: <66302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66302#issuecomment-519321700
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, why do these modules need `services.dbus.packages` when `config.system.path` is already added already?
* https://github.com/NixOS/nixpkgs/blob/47b551c6a854a049045455f8ab1b8750e7b00625/nixos/modules/services/system/dbus.nix#L96

> We could make automatic service registration for all packages installed to one of NIX_PROFILES but for packages run directly from result directory, we would need some sort of daemon watching profiles. We were talking about it on IRC few days ago.

That would be much more intuitive.
