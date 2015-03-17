From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] iojs: Fix update script, update iojs
Date: Tue, 17 Mar 2015 22:02:04 +0000
Message-ID: <6866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6866
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix-instantiate invocations only work correctly if this script is
run from the root directory of nixpkgs, or in a directory without a
default.nix file and NIX_PATH set appropriately.

[https://reviewable.io/review_button.png](https://reviewable.io/reviews/nixos/nixpkgs/6866)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6866
base-commit: 30beb0ad7df2bdfc88fdd95bd25b28a9b8dd0c12
