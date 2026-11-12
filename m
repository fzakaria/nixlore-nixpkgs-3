From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super: 0.3.0 -> 0.6.0
Date: Thu, 12 Nov 2026 07:36:30 +0000
Message-ID: <587057.patch.cadf8f810810@nixpkgs.nixlore.dev>
In-Reply-To: <587057@nixpkgs.nixlore.dev>
References: <587057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587057/commits/cadf8f8108107cb4dbb6482e7cfc8462540baaca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/super/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/super/package.nix b/pkgs/by-name/su/super/package.nix
index 0c277f7d2641..6bd3e1b6af66 100644
--- a/pkgs/by-name/su/super/package.nix
+++ b/pkgs/by-name/su/super/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "super";
-  version = "0.3.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "superdb";
     repo = "super";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T/L5w15gZVTbs0jHTkHPnHwTJ2s+ILfouHyQMEXkq1M=";
+    hash = "sha256-TgG1i+//NUvvSBLYbad1KT4+wVA2OqlsDB7emUq/iwY=";
   };
 
-  vendorHash = "sha256-EkQatync50uz4dSVrX0lIAh4FaEMRR6UTsYZATi+kNw=";
+  vendorHash = "sha256-fX20nulnLkOnlIpIU/ujqVIMJIA3VMXqMe87q8Bi+Fw=";
 
   ldflags = [
     "-s"
