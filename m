From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xserver: fix #16641 again, undoing part of 07fc652
Date: Wed, 03 Aug 2016 18:07:36 +0000
Message-ID: <17487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17487
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

If someone could double-check this for me, using NixOS in a virtualbox guest, slim as the display manager, my X server crashes with the vboxmouse error message in commits following 07fc652.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17487
base-commit: e696c48333a907d1c04e6859c54e3d1d038eb317
