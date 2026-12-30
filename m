From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-bsnes: 0-unstable-2026-12-02 -> 0-unstable-2026-12-11
Date: Wed, 30 Dec 2026 13:55:42 +0000
Message-ID: <609441.patch.2f427520f5a1@nixpkgs.nixlore.dev>
In-Reply-To: <609441@nixpkgs.nixlore.dev>
References: <609441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609441/commits/2f427520f5a195d1e3a1ac1b9f0907a2ba5b5475
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-bsnes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-bsnes/package.nix b/pkgs/by-name/hi/highscore-bsnes/package.nix
index f083696337ec..97312a55d36a 100644
--- a/pkgs/by-name/hi/highscore-bsnes/package.nix
+++ b/pkgs/by-name/hi/highscore-bsnes/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-bsnes";
-  version = "0-unstable-2026-12-02";
+  version = "0-unstable-2026-12-11";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "bsnes";
-    rev = "28e0cfe79442b2da1132304d257c40ff2a8f4ae1";
-    hash = "sha256-75pfUyIW9VQjjFgXwqeBCcDqrgAX8Y5EH//Zc59k3O4=";
+    rev = "90c325448c77af237f55ded5c1d0b39d5dfa24b8";
+    hash = "sha256-LM4nf0yLwb9KJJw9CtsF4i1ETJTEtrAQJPBqDHpD4o4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/bsnes";
