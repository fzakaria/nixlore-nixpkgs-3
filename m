From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gnome3-flashback: init
Date: Sat, 19 Oct 2019 23:17:24 +0000
Message-ID: <71212.c544205046@nixpkgs.nixlore.dev>
In-Reply-To: <71212@nixpkgs.nixlore.dev>
References: <71212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71212#issuecomment-544205046
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so the feature to use different wm with gnome-flashback doesn't work as expected.

So for example, with i3, it doesn't work without i3 installed because it needs its desktop file to launch required components. And even if I do this, none of the flashback components are visible (or maybe I just don't understand i3). And with xmonad there's no desktop file so it shows the "fail whale" requesting you to logout. (and gnome-flashback components are tiled)

I don't really get why things have to be done in this way, can't you just do `gnome-flashback+wm` with x11?

@jtojnar Has this ever worked?
