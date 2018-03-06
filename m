From: =?utf-8?q?S=C3=A9bastien_Maccagnoni?= <sebastien@maccagnoni.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Revert "nodePackages vue-cli and @vue/cli: init at 2.9.3 and 3.0.0-beta5"
Date: Tue, 06 Mar 2018 20:22:46 +0000
Message-ID: <36391.patch.e2faf5058cc5@nixpkgs.nixlore.dev>
In-Reply-To: <36391@nixpkgs.nixlore.dev>
References: <36391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36391/commits/e2faf5058cc5b86d5e80d6aeea6c0997ba718ab2
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a4b8fa880f54436416500f97aa599a5c7ad73663, in order
to re-apply it after uppgrading node2nix.
---
 .../node-packages/node-packages-v6.json       |    1 -
 .../node-packages/node-packages-v6.nix        | 1988 +++-------
 .../node-packages/node-packages-v8.json       |    2 -
 .../node-packages/node-packages-v8.nix        | 3516 +----------------
 4 files changed, 641 insertions(+), 4866 deletions(-)

[nixlore: this patch is 315237 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages-v6.json b/pkgs/development/node-packages/node-packages-v6.json
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e2faf5058cc5b86d5e80d6aeea6c0997ba718ab2.patch
