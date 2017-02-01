From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] default nixos config: add firewall options.
Date: Wed, 01 Feb 2017 09:51:54 +0000
Message-ID: <22336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22336
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By showing how to open ports in the firewall and how to disable it, we make users aware that there is a firewall enabled by default.

This implements the idea behind #12957 (as outlined by https://github.com/NixOS/nixpkgs/pull/12957#issuecomment-186649143), without changing the default value.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22336
base-commit: d66fa9acfd65c6a0fdffd71812964a5066a1acea
