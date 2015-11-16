From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] replace-dependency.nix: new feature
Date: Mon, 16 Nov 2015 01:04:10 +0000
Message-ID: <11041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11041
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When replace-dependency is given a drv that doesn't actually depend on oldDependency, then just return back the original drv but also issue a warning.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11041
base-commit: ee5f7d4c16725008d3f6964975ebdfa6afb8ad9f
