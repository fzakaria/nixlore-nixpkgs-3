From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freifunk-meshviewer: 14.0.0 -> 14.1.0
Date: Thu, 24 Dec 2026 22:13:06 +0000
Message-ID: <607066.patch.8cb986a9faa6@nixpkgs.nixlore.dev>
In-Reply-To: <607066@nixpkgs.nixlore.dev>
References: <607066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607066/commits/8cb986a9faa69ff526923dfde244b810ee2387d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freifunk-meshviewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freifunk-meshviewer/package.nix b/pkgs/by-name/fr/freifunk-meshviewer/package.nix
index dc67cbc9dcd1..076f01e0198b 100644
--- a/pkgs/by-name/fr/freifunk-meshviewer/package.nix
+++ b/pkgs/by-name/fr/freifunk-meshviewer/package.nix
@@ -7,7 +7,7 @@
 buildNpmPackage (finalAttrs: {
   pname = "freifunk-meshviewer";
 
-  version = "14.0.0";
+  version = "14.1.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -16,10 +16,10 @@ buildNpmPackage (finalAttrs: {
     owner = "freifunk";
     repo = "meshviewer";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-J1QvXF39H3oiJwmKYqQq/QoRq3ZUI9AlfaRkehmnxEU=";
+    sha256 = "sha256-X62kpe4swUkSMHGo+DcHpFu+2kkrXM0BQtVx/cI92DE=";
   };
 
-  npmDepsHash = "sha256-qlOWxAgcOMKhc4FcBdvtxmadMtaDwnjQgYRnnIwYM00=";
+  npmDepsHash = "sha256-tXs+YeJrpBwDEDtvQu8o/LMwyIWr+vbAeyiw4YIuotI=";
 
   installPhase = ''
     mkdir -p $out/share/freifunk-meshviewer/
