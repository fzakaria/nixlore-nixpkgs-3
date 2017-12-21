From: "Roger Qiu" <roger.qiu@polyhack.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.dat: init at 13.9.2
Date: Thu, 21 Dec 2017 12:42:30 +0000
Message-ID: <32939.patch.c4bb4252cb35@nixpkgs.nixlore.dev>
In-Reply-To: <32939@nixpkgs.nixlore.dev>
References: <32939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32939/commits/c4bb4252cb351dae91797bf32186697a836ebadb
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds dat to both nodePackages_6_x and nodePackages_8_x.
This package requires node-gyp-build which is also added to both package sets.
Finally nodePackages_8_x was missing node-gyp and node-pre-gyp.
---
 pkgs/development/node-packages/default-v6.nix |    6 +-
 pkgs/development/node-packages/default-v8.nix |    6 +-
 .../node-packages/node-packages-v4.nix        |   74 +-
 .../node-packages/node-packages-v6.json       |    2 +
 .../node-packages/node-packages-v6.nix        | 3733 ++++++++++----
 .../node-packages/node-packages-v8.json       |    4 +
 .../node-packages/node-packages-v8.nix        | 4321 ++++++++++++++++-
 7 files changed, 6854 insertions(+), 1292 deletions(-)

[nixlore: this patch is 322754 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/default-v6.nix b/pkgs/development/node-packages/default-v6.nix
diff --git a/pkgs/development/node-packages/default-v8.nix b/pkgs/development/node-packages/default-v8.nix
diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
diff --git a/pkgs/development/node-packages/node-packages-v6.json b/pkgs/development/node-packages/node-packages-v6.json
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c4bb4252cb351dae91797bf32186697a836ebadb.patch
