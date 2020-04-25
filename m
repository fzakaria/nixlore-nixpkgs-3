From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME keeps suspending on unstable
Date: Sat, 25 Apr 2020 19:46:53 +0000
Message-ID: <42053.c619431510@nixpkgs.nixlore.dev>
In-Reply-To: <42053@nixpkgs.nixlore.dev>
References: <42053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-619431510
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Setting
> > ```nix
> > services.xserver.displayManager.gdm.autoSuspend = false;
> > ```
> > 
> > 
> > should fix this until upstream sorts this out with a proper interface.
> 
> And for lightdm?

I believe lightdm and GDM will have nothing in common, so it wouldn't be this issue for lightdm.
