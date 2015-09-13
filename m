From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix libxcb missing xinput support
Date: Sun, 13 Sep 2015 06:41:08 +0000
Message-ID: <9835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9835
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, libxcb does not have xinput enabled by default. This change explicitly enables it, making it possible to build applications that use xinput with xcb on nix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9835
base-commit: 52868789983f5e6f35aa1c504314e242b3b2a47a
