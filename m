From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Separate fix-point from config importing hacks and other impurities
Date: Sat, 09 Jul 2016 22:51:18 +0000
Message-ID: <16826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16826
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracted from https://github.com/NixOS/nixpkgs/pull/15043 .

@Mathnerd314 had the idea of just putting `impure.nix` in `/default.nix` (not `/pkgs/top-level/default.nix`), which should be considered.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16826
base-commit: 4b8c31d981c0bf35c860bf44df04bcdbb5865685
