From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos.tests.keymap.*: increase timeouts
Date: Sat, 25 Nov 2017 07:54:50 +0000
Message-ID: <32020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32020
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why, but the keymap test have been timing out relatively often on Hydra lately, requiring manual restarts. Perhaps some builders tend to get overloaded.

@aszlig: any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32020
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
