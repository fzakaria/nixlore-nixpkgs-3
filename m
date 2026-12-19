From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] dux-calendar: 2.2.0 -> 2.2.1
Date: Sat, 19 Dec 2026 09:54:36 +0000
Message-ID: <604588.patch.a98858bde5e2@nixpkgs.nixlore.dev>
In-Reply-To: <604588@nixpkgs.nixlore.dev>
References: <604588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604588/commits/a98858bde5e289d0307cd68fd6ee46db28fc4fc7
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-calendar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dux-calendar/package.nix b/pkgs/by-name/du/dux-calendar/package.nix
index 002fde4cd0b7..e6fa3211ac8f 100644
--- a/pkgs/by-name/du/dux-calendar/package.nix
+++ b/pkgs/by-name/du/dux-calendar/package.nix
@@ -11,7 +11,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "dux-calendar";
-  version = "2.2.0";
+  version = "2.2.1";
 
   __structuredAttrs = true;
 
@@ -20,7 +20,7 @@ buildGo127Module (finalAttrs: {
     repo = "dux-calendar";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-prIE67nZ37QQ+eYqHZDR3IVB3yqjKSbGnVilMsLhYVU=";
+    hash = "sha256-AEk8m1ohz6RUCKsi4ggbSIAE9oeX3u95lDczeKjLwhc=";
   };
 
   modRoot = "core";
