From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failing nixos.tests.keymap.dvp test blocks channel update
Date: Wed, 06 Jun 2018 06:58:30 +0000
Message-ID: <41538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41538
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.keymap.dvp.x86_64-linux, the test `nixos:trunk-combined:nixos.tests.keymap.dvp.x86_64-linux` has failed consistently for 2+ weeks and is blocking an update of the `nixos-unstable` channel. Could someone who knows what this code is doing please have a look?

@aszlig, maybe?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41538
