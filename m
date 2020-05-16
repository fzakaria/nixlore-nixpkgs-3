From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Connect non-functional on Sway
Date: Sat, 16 May 2020 19:46:58 +0000
Message-ID: <87785.c629697223@nixpkgs.nixlore.dev>
In-Reply-To: <87785@nixpkgs.nixlore.dev>
References: <87785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87785#issuecomment-629697223
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using KDE connect without flaws on Awesome WM (Xorg). It could be a networking issue. Could you give some info regarding your network configuration? Also, if you use any of https://nixos.org/nixos/options.html#avahi it could help to list the options you set from that category as well.

Also, it'll be nice to see the output of kdeconnect-indicator when you start it from a terminal. When you do that, make sure via a processes viewer that no `kdeconnectd` process is running (to make sure `kdeconnect-indicator` will spawn it on it's own).
