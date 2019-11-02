From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nodePackages: regenerate set
Date: Sat, 02 Nov 2019 00:51:49 +0000
Message-ID: <72506.patch.79ca23ba68c2@nixpkgs.nixlore.dev>
In-Reply-To: <72506@nixpkgs.nixlore.dev>
References: <72506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72506/commits/79ca23ba68c2897aa3e13e1a5c488958385168ad
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v10.nix         |    2 +-
 .../node-packages/composition-v12.nix         |    2 +-
 .../node-packages/composition-v13.nix         |    4 +-
 .../node-packages/node-packages-v10.nix       | 6646 ++++++++++-------
 .../node-packages/node-packages-v12.nix       |   40 +-
 .../node-packages/node-packages-v13.nix       |   10 +-
 .../node-packages/shell-generate.nix          |    3 +-
 7 files changed, 4145 insertions(+), 2562 deletions(-)

[nixlore: this patch is 513299 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition-v10.nix b/pkgs/development/node-packages/composition-v10.nix
diff --git a/pkgs/development/node-packages/composition-v12.nix b/pkgs/development/node-packages/composition-v12.nix
diff --git a/pkgs/development/node-packages/composition-v13.nix b/pkgs/development/node-packages/composition-v13.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix
diff --git a/pkgs/development/node-packages/node-packages-v13.nix b/pkgs/development/node-packages/node-packages-v13.nix
diff --git a/pkgs/development/node-packages/shell-generate.nix b/pkgs/development/node-packages/shell-generate.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/79ca23ba68c2897aa3e13e1a5c488958385168ad.patch
