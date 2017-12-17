From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-13: init
Date: Sun, 17 Dec 2017 20:28:39 +0000
Message-ID: <32763.c352282927@nixpkgs.nixlore.dev>
In-Reply-To: <32763@nixpkgs.nixlore.dev>
References: <32763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32763#issuecomment-352282927
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense!

In master, they have ported all of Xfce core and all default apps to GTK+ 3 except `xfwm4`. That makes me think it will be released soon, but of course they don't have any public deadline or roadmap. Probably not in the next several months, but given their release cycle even half a year from now is soon.

I agree. I'm not yet sure whether I should extend the current NixOS module with swappable implementation (e.g. by adding `services.xserver.desktopManager.xfce.attrset` option where a top-level Xfce attrset is passed as a value), or if I should just make a new one.
