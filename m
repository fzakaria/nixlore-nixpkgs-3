From: "Christine Koppelt" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] node-packages: update & cleanup * update packages for v4 * remove files and generation for v0_10 and v5 as nodejs-5_x and nodejs-0_10 are no longer supported
Date: Sat, 29 Oct 2016 21:29:41 +0000
Message-ID: <19980.patch.182b1c277797@nixpkgs.nixlore.dev>
In-Reply-To: <19980@nixpkgs.nixlore.dev>
References: <19980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19980/commits/182b1c277797a6b3ae10c752314e80e98a17d61e
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v5.nix          |    16 -
 .../node-packages/default-v0_10.nix           |    33 -
 pkgs/development/node-packages/default-v5.nix |    44 -
 pkgs/development/node-packages/generate.sh    |     1 -
 pkgs/development/node-packages/node-env.nix   |    93 +-
 .../node-packages/node-packages-v4.nix        |  5401 ++--
 .../node-packages/node-packages-v5.nix        | 26989 ----------------
 7 files changed, 2928 insertions(+), 29649 deletions(-)
 delete mode 100644 pkgs/development/node-packages/composition-v5.nix
 delete mode 100644 pkgs/development/node-packages/default-v0_10.nix
 delete mode 100644 pkgs/development/node-packages/default-v5.nix
 delete mode 100644 pkgs/development/node-packages/node-packages-v5.nix

[nixlore: this patch is 1230409 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition-v5.nix b/pkgs/development/node-packages/composition-v5.nix
diff --git a/pkgs/development/node-packages/default-v0_10.nix b/pkgs/development/node-packages/default-v0_10.nix
diff --git a/pkgs/development/node-packages/default-v5.nix b/pkgs/development/node-packages/default-v5.nix
diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
diff --git a/pkgs/development/node-packages/node-packages-v5.nix b/pkgs/development/node-packages/node-packages-v5.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/182b1c277797a6b3ae10c752314e80e98a17d61e.patch
