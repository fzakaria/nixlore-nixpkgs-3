From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift doesn't work with geoclue location provider
Date: Wed, 05 Sep 2018 16:51:45 +0000
Message-ID: <45994.c418802088@nixpkgs.nixlore.dev>
In-Reply-To: <45994@nixpkgs.nixlore.dev>
References: <45994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45994#issuecomment-418802088
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ma9e 
> error: The option `services.xserver.desktopManager.gnome' defined in `/etc/nixos/configuration.nix' does not exist.

That's because the option is called `services.xserver.desktopManager.gnome3.enable`
Also are you sure you did `services.geoclue2.enable = true;`?

@michaelpj Where is redshift being whitelisted?
