From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Update/Improve ati_unfree.
Date: Sat, 20 Sep 2014 13:28:18 +0000
Message-ID: <4185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4185
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump for ati_unfree drivers, and several patches to fix/improve their support under nixos.

Related Issue: https://github.com/NixOS/nixpkgs/issues/3989

The drivers haven't been testing on 32bit linux, and it would be good to test them on more graphics cards. Mostly likely worth merging regardless.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4185
base-commit: 9f15333589a7c3e2bc6de5e2117264813ab8f10c
