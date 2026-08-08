From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/45] libretro.gearcoleco: 1.8.2 -> 1.8.3
Date: Sat, 08 Aug 2026 19:58:30 +0000
Message-ID: <550583.patch.8fef209d05d5@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/8fef209d05d5efc785bbaaa3b560194d9622298d
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
index e8fb201e80c8..aad45bcf0a58 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
@@ -8,13 +8,13 @@
 
 mkLibretroCore (finalAttrs: {
   core = "gearcoleco";
-  version = "1.8.2";
+  version = "1.8.3";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "Gearcoleco";
     tag = finalAttrs.version;
-    hash = "sha256-scVvp1PlAkldPYWmluLjQFmXkYlmOCB/sKIGz95t3kY=";
+    hash = "sha256-oe4JCUGsDy9ErDmuAqx7uYzNGj6ZUJnD5PwQfj/3bYo=";
   };
 
   sourceRoot = "source/platforms/libretro";
