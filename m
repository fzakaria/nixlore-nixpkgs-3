From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: set -Wno-error globally
Date: Wed, 14 Mar 2018 19:52:26 +0000
Message-ID: <37017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37017
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This sets '-Wno-error' globally.

To be accompanied with treewide removals of '-Wno-error' eventually.

See https://groups.google.com/forum/#!topic/nix-devel/xueZrmpSDoo for more discussion.

Interested in feedback before preceding. Hopefully this doesn't break anyone's workflow.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37017
base-commit: c461c00201e9727ad0ce403bdf6245a9f94b6236
