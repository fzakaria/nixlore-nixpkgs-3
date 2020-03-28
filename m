From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] pythonPackages.ntlm-auth: 1.0.3 -> 1.4.0 to fix build
Date: Sat, 28 Mar 2020 02:02:12 +0000
Message-ID: <83564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83564
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports https://github.com/NixOS/nixpkgs/pull/83560

Fixed failing build:
https://hydra.nixos.org/build/115517329

CC @NixOS/nixos-release-managers
ZHF: #80379

(cherry picked from commit 8cd2c6d579624222c4a52e2034d090720d75f24e)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83564
base-commit: 7e1b6e4a7be9522bc896bbf7558266601251a696
