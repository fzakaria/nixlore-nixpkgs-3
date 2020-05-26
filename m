From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add pipewire patch for wayland users
Date: Tue, 26 May 2020 19:45:44 +0000
Message-ID: <84233.c634239543@nixpkgs.nixlore.dev>
In-Reply-To: <84233@nixpkgs.nixlore.dev>
References: <84233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84233#issuecomment-634239543
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's missing in the overlay though are the pipewire.service and xdg-desktop-portal-wlr.service as well as maybe some ENV vars from configuration.nix iirc.
-- edit Information is contained in this [commit](https://github.com/calbrecht/nixpkgs-overlays/commit/62c7893039c9ebe8856eb2d507a1d6e27530b939#diff-8c771e1dc57dcef38849edaa945d4e32) and this [commit](https://github.com/calbrecht/nixpkgs-overlays/commit/75d09e76cad88554c4454cfbf55e92b97da4a4be#diff-8c771e1dc57dcef38849edaa945d4e32)
-- edit edit but [master](https://github.com/calbrecht/nixpkgs-overlays/blob/master/nixpkgs/default.nix#L65) from nixpkgs-overlays has the latest overlays for firefox with pipewire-0.3
-- edit edit edit collected all required settings and files in the [Readme](https://github.com/calbrecht/nixpkgs-overlays/blob/master/Readme.md) (hope nothings missing)
