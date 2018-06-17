From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] not-detected: use lib.mkDefault
Date: Sun, 17 Jun 2018 20:28:21 +0000
Message-ID: <42136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42136
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way currently `nixos-generate-config` works requires user that doesn't want to run non-free firmware to set `hardware.enableRedistributableFirmware = lib.mkForce false;`. It would be nicer if `lib.mkForce` was not required.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42136
base-commit: 176380dbbbbf53434c0833f0120fff52c9e0902c
