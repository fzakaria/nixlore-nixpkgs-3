From: "joshuafcole" <joshuafcole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Synergy: Autostart option starts regardless of whether X11 is up.
Date: Thu, 27 Aug 2015 06:59:51 +0000
Message-ID: <9468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9468
X-GitHub-Login: joshuafcole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Synergy crashes without an X Display available, but the autostart option attempts to start synergy  regardless of whether login is graphical or TTY. It would probably make more sense to spawn this after graphical.target.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/synergy.nix#L98

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9468
