From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.33 -> 1.1
Date: Sat, 21 Sep 2019 03:33:51 +0000
Message-ID: <69182.c533763863@nixpkgs.nixlore.dev>
In-Reply-To: <69182@nixpkgs.nixlore.dev>
References: <69182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69182#issuecomment-533763863
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure! I also noticed this and am excited to see it, I just didn't know that it would be preferable to switch already, since it's still new. I'll do this now.

:fireworks: Meson :smile: 

> I was thinking about doing this kind of thing in a followup PR. As for why I don't just add it there, I have some reservations: This is an X11 specific file, but these udev rules are just as important if you are using Wayland. Would it make sense to perhaps have a config.hardware.wacom config option instead that includes the udev rules? Not sure exactly how it should be structured in relation to config.services.xserver.wacom.

It appears to be organized at `modules/services/x11/hardware/wacom.nix`.
I agree it would be a good followup PR, it appears the module is outdated and predated wayland's relevance. I'd say a hardware option would make sense, though I probably need to refresh my memory on this component.
