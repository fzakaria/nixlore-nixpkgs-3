From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Fix fallout after splitting `nix` to multiple outputs
Date: Sun, 24 Apr 2016 16:33:13 +0000
Message-ID: <14953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14953
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #14902 where the Gummiboot boot generator (and presumably lots of other things) failed if `nix.package` was specified by the user.

It is worth mentioning that those `treewide` mass-replace commits would not be needed with #14766 applied.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14953
base-commit: cbaca6aa7175d10b3c9820232965a797ca4bb45d
