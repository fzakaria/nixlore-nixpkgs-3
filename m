From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solidcraft: 0.75.0 -> 0.79.0
Date: Fri, 01 Jan 2027 18:51:02 +0000
Message-ID: <610245.patch.2511834ba429@nixpkgs.nixlore.dev>
In-Reply-To: <610245@nixpkgs.nixlore.dev>
References: <610245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610245/commits/2511834ba4295e312474ba7ffbffed5c4a71433c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solidcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
index 8258702c9587..198d6b471387 100644
--- a/pkgs/by-name/so/solidcraft/package.nix
+++ b/pkgs/by-name/so/solidcraft/package.nix
@@ -25,17 +25,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "solidcraft";
-  version = "0.75.0";
+  version = "0.79.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tangency-labs";
     repo = "solidcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CJqeNpbr0+TMZGTDKk6yXZKu9nCkcxzKHb/Zy5RBzcA=";
+    hash = "sha256-wInd4xgPULwdR+G2mJJNLyggvsug1e06NoOmSwleMwo=";
   };
 
-  cargoHash = "sha256-0CPLrXWFv4o6jo6Ze5w+9G5Ql8TCFQ30TiDQ+iSUxDE=";
+  cargoHash = "sha256-b+U3EwGTxKdLM04ZbQoZnU+2Fyj0YDTbous3q1mf8kE=";
 
   cargoBuildFlags = [
     "-p"
