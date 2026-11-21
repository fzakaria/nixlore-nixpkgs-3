From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] zls_0_17: 0.17.0 -> 0.17.1
Date: Sat, 21 Nov 2026 12:32:46 +0000
Message-ID: <591265.patch.33a79d9bf48c@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/33a79d9bf48ccc82040deeb621f9cd81657db8ca
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zigtools/zls/releases/tag/0.17.1
Diff: https://github.com/zigtools/zls/compare/0.17.0...0.17.1
---
 pkgs/development/tools/zls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/zls/default.nix b/pkgs/development/tools/zls/default.nix
index 80030f552b32..fcfbaee6b6d1 100644
--- a/pkgs/development/tools/zls/default.nix
+++ b/pkgs/development/tools/zls/default.nix
@@ -96,14 +96,14 @@ lib.mapAttrs (_: extension: stdenv.mkDerivation (lib.extends common extension))
   };
 
   zls_0_17 = finalAttrs: {
-    version = "0.17.0";
+    version = "0.17.1";
 
     src = fetchFromGitHub {
       owner = "zigtools";
       repo = "zls";
       tag = finalAttrs.version;
       fetchSubmodules = true;
-      hash = "sha256-T9M+HveJagHY6EMvwpwlF9TrxmliefkuZ0NZ5Z1Ar90=";
+      hash = "sha256-Uumcr1z2C6Z+NJUAuVzZscqvLetJSffNiHIvJnoHUK0=";
     };
 
     zigDeps = zig_0_17.fetchDeps {
