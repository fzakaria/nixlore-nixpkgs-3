From: "Isaac McQueen" <imcqueendev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: 18.28.0 -> 18.29.0
Date: Fri, 25 Dec 2026 17:59:25 +0000
Message-ID: <607322.patch.656d4b04043c@nixpkgs.nixlore.dev>
In-Reply-To: <607322@nixpkgs.nixlore.dev>
References: <607322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607322/commits/656d4b04043c97c5239a2655210d05d4ba75de78
X-GitHub-Login: imcquee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Changelog: https://github.com/atuinsh/atuin/releases/tag/v18.29.0
---
 pkgs/by-name/at/atuin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 35a2e2a69143..57b1a3b6f31e 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "atuin";
-  version = "18.28.0";
+  version = "18.29.0";
 
   src = fetchFromGitHub {
     owner = "atuinsh";
     repo = "atuin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J2AeVX58Sfl0WgbAJMfhv7OL3vPsF46LpvTyKqZ6KL0=";
+    hash = "sha256-ViD00kcxumxRiemerHPudtRfXId6fEM3lSKgDaZ9Iyo=";
   };
 
-  cargoHash = "sha256-jStFR1P+qEoUj1ibrV0f6yn1j9zptkEq57o0EORx7dU=";
+  cargoHash = "sha256-flLBYaDAOBFKqLPIJq812Ba4zAMF+PQqctUUKRoZk2w=";
 
   # atuin's default features include 'check-updates', which do not make sense
   # for distribution builds. List all other default features.
