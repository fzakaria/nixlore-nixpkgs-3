From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins: warn if alias is used inside overrides
Date: Fri, 14 Sep 2018 04:25:37 +0000
Message-ID: <46638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46638
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the vimPlugins structure to be like stage.nix and top-level/aliases.nix.

vimPlugins was breaking evaluation if config.allowAliases was set to false, and we wanted to make sure it is harder to do that in the future.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46638
base-commit: 61b2e0cba8d1faacd5ea80c6a332c1840412be19
