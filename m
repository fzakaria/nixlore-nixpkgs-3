From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] octo-sts: 0.14.4 -> 0.15.0
Date: Fri, 01 Jan 2027 09:53:04 +0000
Message-ID: <610097.patch.2b1812c51ba6@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/2b1812c51ba64fb3e1c12a8ac98db32b930d9554
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a1e820e484259fe51a268761bdd539c9a4c6b3b)
---
 pkgs/by-name/oc/octo-sts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/octo-sts/package.nix b/pkgs/by-name/oc/octo-sts/package.nix
index c6a071d31e65..0e0a3b1210ec 100644
--- a/pkgs/by-name/oc/octo-sts/package.nix
+++ b/pkgs/by-name/oc/octo-sts/package.nix
@@ -6,7 +6,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "octo-sts";
-  version = "0.14.4";
+  version = "0.15.0";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ buildGo127Module (finalAttrs: {
     owner = "octo-sts";
     repo = "app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B3hd/mP8fxOSyltrh4ySn16rEkiUjJ2ZpTDxETMjrjY=";
+    hash = "sha256-osBa+v2Zihug5PhA1X2ZegK4FkS5nuUGrLQ8+cTRtug=";
   };
 
-  vendorHash = "sha256-eHGQwnshnC8YGcGtpLMwyTBlM/t/YD82mE/Bmp2oB/g=";
+  vendorHash = "sha256-jTrApMT8Na/15x4KeRzpjCvlkgYRFJc5u+zA/vE80Hk=";
 
   # Upstream publishes container images for these two components.
   subPackages = [
