From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in fdl13 license description
Date: Sun, 28 Aug 2016 06:34:17 +0000
Message-ID: <18053.patch.4a5b2e59ecc7@nixpkgs.nixlore.dev>
In-Reply-To: <18053@nixpkgs.nixlore.dev>
References: <18053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18053/commits/4a5b2e59ecc76e95804f3d4060f6eef1cee46ba0
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index c91b0c21a061..3708b1eb15cf 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -188,7 +188,7 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
 
   fdl13 = spdx {
     spdxId = "GFDL-1.3";
-    fullName = "GNU Free Documentation License v1.2";
+    fullName = "GNU Free Documentation License v1.3";
   };
 
   free = {
