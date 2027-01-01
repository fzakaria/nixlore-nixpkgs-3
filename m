From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] bomly: 0.30.2 -> 0.30.3
Date: Fri, 01 Jan 2027 23:56:18 +0000
Message-ID: <610364.patch.a45f6531a728@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/a45f6531a7284022f3ea767d2a1ca389e3fa40d7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bomly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bomly/package.nix b/pkgs/by-name/bo/bomly/package.nix
index 0e68cf9c7cb7..3ca65626f4fa 100644
--- a/pkgs/by-name/bo/bomly/package.nix
+++ b/pkgs/by-name/bo/bomly/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "bomly";
-  version = "0.30.2";
+  version = "0.30.3";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "bomly-dev";
     repo = "bomly-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kr/YkBh4jNvgGckuqpGMLSBmqRFH/nfmv+Yl+aW0aqU=";
+    hash = "sha256-4rHDwlZPlI+sWhpGD1L4ItLbRH+1husH01FrqCxfP14=";
   };
 
-  vendorHash = "sha256-kihiOYHLzuEQ8zvokfec0byphislP2XtWo6nH4y55j0=";
+  vendorHash = "sha256-fZqZrTYB2CvF7Tv1Xrqzr6TRtdsD4lNSORmCLoMXLSI=";
 
   # .gitattributes excludes all testdata from the GitHub tarball
   postPatch = ''
