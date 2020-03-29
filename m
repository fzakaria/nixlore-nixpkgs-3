From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: starting multiple x sessions
Date: Sun, 29 Mar 2020 05:47:59 +0000
Message-ID: <83646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83646
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: turns out sysrqs can be disabled individually...

~~`startx` fails really badly in the default complete-lack of configuration. Can we PLEASE do something about it?~~
~~`startx` is not typically seen as a "nuke your access to the entirety of what constituted your current session unless you have ssh" command.~~

~~I'm writing this in a fit of rage so maybe I can come back and fix the issue up a bit later;
Given how great we are, why can't we support a sane way of starting multiple X sessions?
Ever since the switch to systemd I've not seen any of this work anywhere, though other linuxes seem to support it somehow.~~

~~Currently I just tried `nix-shell -p xorg.xinit --run startx`, which resulted in all input to my machine besides the power button hanging and is reproducible in the 19.09 graphical iso.
If I press the power button the machine goes into a normal shutdown path.
I cannot switch TTYs in the hung state, but I can normally. The machine appears to continue computing, just all input hangs. (How is that even possible outside X11?)~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83646
