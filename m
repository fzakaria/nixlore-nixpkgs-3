From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-manual: Fix reference to obsolete configuration option
Date: Sun, 07 Sep 2014 02:17:28 +0000
Message-ID: <3994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3994
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"services.xserver.driSupport32Bit" was made obsolete and replaced with "hardware.opengl.driSupport32Bit" a while back, updating the nvidia section of the manual as such.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3994
base-commit: 4ead67b785fc666aaebaa3958b034dca28d61f19
