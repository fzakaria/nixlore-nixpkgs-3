From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam icon is broken and huge with gnome-shell
Date: Tue, 21 Feb 2023 06:32:08 +0000
Message-ID: <87774.c1437925925@nixpkgs.nixlore.dev>
In-Reply-To: <87774@nixpkgs.nixlore.dev>
References: <87774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87774#issuecomment-1437925925
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My Steam icon is also broken with polybar's tray when launching via `rofi`. Correct size, but missing icon.
Interestingly, running `steam` from a terminal fixes it. Probably has something to do with how I configure my theming stuff with `home-manager`?
`snixembed` does make it show properly, but using it makes all tray icons always show (some programs e.g. `udiskie` can hide their tray icon when certain conditions are met).
