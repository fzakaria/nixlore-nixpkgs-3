From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Wed, 22 Feb 2023 15:18:42 +0000
Message-ID: <73323.c1440240836@nixpkgs.nixlore.dev>
In-Reply-To: <73323@nixpkgs.nixlore.dev>
References: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323#issuecomment-1440240836
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be honest, if I had the time I'd love to help work on NixOS's "native" steam implementation and related pieces like Proton, Proton-GE etc., but when I last looked at it a few months ago, I ran into issues with various games (in particular, as I recall, any games that used Unity engine, but other types of games as well); as I have a 19 month old son which has vacuumed up all available time, in order to "just get it working" for the hour or so of precious free time I have every day, I've resorted to installing it via Flatpak, where it's worked pretty flawlessly (it also lets you install Proton and other popular linux steam tools), the only catch is that you have to update Steam via Flatpak and reboot whenever you get a GPU driver update or your games will appear to stop working, which confused me for a while.

This is definitely (IMHO) a subpar and temporary solution (seriously, using Flatpak on NixOS is like using a BlackBerry app store on an iPhone!), but I can say that it works, if you prefer NixOS but want your occasional game sesh without too much hassle. Pretty much 100% of my game library works now, it's been pretty amazing what the Steam Deck has done for Linux gaming actually.

FYI, it's possible to bind-mount the 2 different Steam directories created by Native Steam/Flatpak Steam which might enable you to share your library between them (necessitating possibly only a re-login if you switch clients) and avoid having to re-download all your content.

I'm curious as to what other "nixos gamers" are doing.
