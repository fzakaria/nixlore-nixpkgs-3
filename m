From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] syncthing: 0.11 -> 0.12
Date: Sat, 28 Nov 2015 19:25:18 +0000
Message-ID: <11329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11329
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, keep 0.11 around (in an updated version) and make the
pkg an option to the service module.

This also updates dependencies to at least the version required by 0.12. 0.11 seems to work fine with those, too.

I didn't update relaysrv as something is weird with the build, which I think is due to my missing knowledge about go building infrastructure. Maybe @wkennington might help? However, this at least gets us 0.12 with correct dependencies and the option for people to have 0.11 around, too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11329
base-commit: 67058bf6e34d8ae2abd5dbf461f2d4d524aee487
