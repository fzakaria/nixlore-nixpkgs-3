From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Sun, 25 Aug 2019 19:24:47 +0000
Message-ID: <5071.c524656815@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-524656815
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @primeos are you running firefox-wayland on unstable as well?

Yes (nixos-unstable, it wasn't the most recent release (might be 1-2 weeks behind) but hopefully that shouldn't make a difference in this case).

> Firefox never shows a window and is stuck

That seems like a bug (I though it was just using XWayland instead). Does it print something interesting to the console (when you run it from a terminal)?

> - stable firefox-wayland
> - stable xwayland
> - unstable sway

That's strange... Does `xwayland` from stable vs unstable make the difference?

> Also I use sway unstable just because there's a "rendering" bug that's "fixed" (it still occur but is less painful) in it.

In case it matters (but I guess it shouldn't) I should probably mention that I was using Sway 1.2-rc2 but still with wlroots 0.6.0.
