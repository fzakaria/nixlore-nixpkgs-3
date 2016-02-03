From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: udev rules not triggered after activating a config?
Date: Wed, 03 Feb 2016 09:07:40 +0000
Message-ID: <12790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12790
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When deploying new udev rules, a simple `nixos-rebuild switch` does not suffice. Also, adding an activation script that runs `udevadm trigger` doesn't help because activation scripts are run before the new environment is in place.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12790
