From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hide boot messages when plymouth is enabled
Date: Wed, 07 May 2025 18:36:24 +0000
Message-ID: <32556.c2859833057@nixpkgs.nixlore.dev>
In-Reply-To: <32556@nixpkgs.nixlore.dev>
References: <32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-2859833057
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but there is a feature called smooth transition.

Thanks, I looked it up and it seems interesting. I'm already using GNOME though.

For whatever reason, it no longer shows a frozen Plymouth frame after the monitor blackout transition, and instead just a flat black (lit) screen, which is a huge improvement. I really don't know what caused this and I don't think I did anything with my config.

Also, during shutdown, there's a very *tiny* chance that an extremely brief frame of a 1-2 line console log will be shown. I couldn't read it fast enough though. But Plymouth works *most* of the time.

EDIT: Just updated my flake (which also updated the systemd-boot package) and now the frozen frame is back. So strange.
