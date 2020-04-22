From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] svgwrite: update to 1.4
Date: Wed, 22 Apr 2020 11:31:15 +0000
Message-ID: <85763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85763
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@disassembler It seems that ``python3Packages.svgwrite`` was incorrectly marked as broken in c6be4c1. It seems to build fine, and Python can import the resulting package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85763
base-commit: 9c4b22793ee2ff61615acf65f0903280c9b542f5
