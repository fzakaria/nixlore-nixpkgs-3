From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rename iso_graphical to iso_plasma5
Date: Thu, 05 Dec 2019 21:03:21 +0000
Message-ID: <66640.c562316866@nixpkgs.nixlore.dev>
In-Reply-To: <66640@nixpkgs.nixlore.dev>
References: <66640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66640#issuecomment-562316866
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like the direction this discussion is going!
> 
> Some thoughts:
> 
> Why not call the ISOs `iso_graphical_kde` and `iso_graphical_gnome`? I think "plasma5" is more an implementation detail the end-user don't need to know and KDE is a more common term (see other distros iso name). We will most likely not have "iso_graphical_gnome2" and "iso_graphical_gnome3" at the same time, so the explicit version number is not needed there and is more confusing for users.

I kinda agree, but the nixos options are
* `services.xserver.desktopManager.plasma5.enable`
* `services.xserver.desktopManager.gnome3.enable`

And that particular nixos configuration is what differentiates these artifacts, so I think it's best we name them by this.
