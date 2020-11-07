From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: Optimal NixOS integration
Date: Sat, 07 Nov 2020 14:49:09 +0000
Message-ID: <57602.c723455050@nixpkgs.nixlore.dev>
In-Reply-To: <57602@nixpkgs.nixlore.dev>
References: <57602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57602#issuecomment-723455050
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated [my config (also linked above)](https://gist.github.com/mschwaig/195fe93ed85dea7aaceaf8e1fc6c0e99) to use SDDM instead of GDM. Kanshi still doesn't pick up when outputs are changed on the fly, but this is now a workable setup for me, because I can recover from being left with a black screen easily and every time.

I also wanted to highlight that when I was using GDM I used the [snippet](https://github.com/NixOS/nixpkgs/issues/57602#issuecomment-657762138) that @wkral posted and that itself was working well for avoiding `xserver.enable = true` and looks promising to me.

UPDATE:
I have given up on starting sway from a display manager for now. Right now I'm just manually launching it with `exec sway`, so I'm not using the config I posted myself anymore. There have been some [updates in the wiki that look interesting](https://nixos.wiki/wiki/Sway), but I have not taken a closer look yet.
