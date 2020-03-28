From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce, mate: preferences not shown in menu
Date: Sat, 28 Mar 2020 02:18:46 +0000
Message-ID: <82571.c605381193@nixpkgs.nixlore.dev>
In-Reply-To: <82571@nixpkgs.nixlore.dev>
References: <82571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82571#issuecomment-605381193
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The environment variable `XDG_CURRENT_DESKTOP` can be set to `XFCE` explicitly in the xfce desktop module. At least until a more well structured solution comes up.

That can do it, it would have to be in `services.xserver.desktopManager.session.start`.
