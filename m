From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tirith: 0.5.0 -> 0.5.1
Date: Fri, 25 Dec 2026 20:21:11 +0000
Message-ID: <607364.patch.b703ec348b7c@nixpkgs.nixlore.dev>
In-Reply-To: <607364@nixpkgs.nixlore.dev>
References: <607364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607364/commits/b703ec348b7cb8454cace09ae4b14a357565244d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 244e0563a006c52366d01240945268618097cc56)
---
 pkgs/by-name/ti/tirith/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
index 98d505b53194..9f5e01e242a1 100644
--- a/pkgs/by-name/ti/tirith/package.nix
+++ b/pkgs/by-name/ti/tirith/package.nix
@@ -8,15 +8,15 @@
 }:
 rustPlatform.buildRustPackage (final: {
   pname = "tirith";
-  version = "0.5.0";
+  version = "0.5.1";
   src = fetchFromGitHub {
     owner = "sheeki03";
     repo = "tirith";
     tag = "v${final.version}";
-    hash = "sha256-3gnBEVkYyASzkR7hcZbPKV1QYB30AhS2TQsSY4LPgNU=";
+    hash = "sha256-EGXmnHLkoJij02JCu1C36FHsuoUHoyxKd6BdoclV6bc=";
   };
 
-  cargoHash = "sha256-gM5ahD7EXWiYBskYlO9h54387S8pmean9WeVfFCN7KY=";
+  cargoHash = "sha256-Hn71aogTPcYcc/4x9U96Z31HJnX3TQEOqEyC75pebmg=";
 
   cargoBuildFlags = [
     "-p"
