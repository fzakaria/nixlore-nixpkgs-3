From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] AppArmor updates
Date: Mon, 20 Jul 2015 06:36:50 +0000
Message-ID: <8897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8897
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Briefly, this series changes the default AppArmor version to the latest stable release (picked from https://github.com/NixOS/nixpkgs/tree/nixos/hardened), bumps the AppArmor stable release version, and makes the utilities almost usable.

I've been using this for a while, no regressions thus far.

cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8897
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
