From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift doesn't work with geoclue location provider
Date: Wed, 05 Sep 2018 15:03:12 +0000
Message-ID: <45994.c418764559@nixpkgs.nixlore.dev>
In-Reply-To: <45994@nixpkgs.nixlore.dev>
References: <45994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45994#issuecomment-418764559
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using awesome without a desktop environment. I would try to install one, but that seems to be broken as well:
```
~> nixos-option services.xserver.desktopManager
This attribute set contains:
error:
syntax
error,
unexpected
:,
expecting
```
```
error: The option `services.xserver.desktopManager.gnome' defined in `/etc/nixos/configuration.nix' does not exist.
```

Could this be done DE-agnostically by adding lines to `geoclue.conf`?
