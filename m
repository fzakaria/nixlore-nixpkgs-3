From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Increase Virtualbox disk image size"
Date: Wed, 10 Oct 2018 10:46:56 +0000
Message-ID: <48151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48151
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#46649
and unbreak the build of `nixos.ova.x86_64-linux` ( https://hydra.nixos.org/build/82516491 )

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48151
base-commit: c616d1a89a3e45952c842831612a73f4fb7bd193
