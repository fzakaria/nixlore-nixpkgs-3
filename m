From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/81] mill: 1.4.1 -> 1.4.2
Date: Sat, 26 Dec 2026 17:02:45 +0000
Message-ID: <607698.patch.46c90d511219@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/46c90d51121911ef03461126019c93c7c737f623
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mill/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index c670c2308237..43187d8ce2ae 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -24,15 +24,15 @@ let
   sources = {
     aarch64-darwin = {
       suffix = "native-mac-aarch64";
-      hash = "sha256-l9XxJYC0gEyDgbi4WbaAZ8246bSkhyAI+XS1YmQAl2I=";
+      hash = "sha256-V06vg9/wIVvI9X4ECtd85L+3rW8PI1Mc0N7Q0HN0zek=";
     };
     aarch64-linux = {
       suffix = "native-linux-aarch64";
-      hash = "sha256-PwaJAzW+SoiNg3zKLJPl52mZ+zEnLsu8VRt7YZV9sFI=";
+      hash = "sha256-Gt0RC1Rq/YeLSbH6ltmQCGCy4ymsZvOUC4ocznXEuNQ=";
     };
     x86_64-linux = {
       suffix = "native-linux-amd64";
-      hash = "sha256-Kya1PhMeFIPhbie3e5riZxlT0r2vc2WnDCbCcmmSbW4=";
+      hash = "sha256-hyX9vuj7M/ujCCKiCBk6sxzA/lAwt3ojxMVfuX13F54=";
     };
   };
 
@@ -42,7 +42,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mill";
-  version = "1.4.1";
+  version = "1.4.2";
 
   __structuredAttrs = true;
   strictDeps = true;
