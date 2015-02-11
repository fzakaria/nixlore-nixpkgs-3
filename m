From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Conflicting documentation about wpa_supplicant.conf
Date: Wed, 11 Feb 2015 04:59:32 +0000
Message-ID: <6298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6298
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The options documentation in `nixos/modules/services/networking/wpa_supplicant.nix` says two contradictory things:
- NixOS currently does not generate `wpa_supplicant.conf`.
- If `userControlled.enable` is true, be sure not to create `wpa_supplicant.conf`

Probably the first message should be updated to say under what conditions `wpa_supplicant.conf` will be auto-generated, but I don't know how this works.

Paging @edolstra, who seems to be the only one editing `wpa_supplicant.nix` (sorry!)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6298
