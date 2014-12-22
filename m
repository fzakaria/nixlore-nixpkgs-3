From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modules: Extract mkAliasDefinition from the rename.nix NixOS module.
Date: Mon, 22 Dec 2014 21:41:31 +0000
Message-ID: <5441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5441
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(see code comment)
Add mkAliasDefinition, which is a convenient property used to transfer all definitions and their properties from one option to another. This property is useful for renaming options, and also for including properties from another module system, including sub-modules.

cc @offlinehacker

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5441
base-commit: 4e558732e7714ad69a6d0ad2b052f2efdde76376
