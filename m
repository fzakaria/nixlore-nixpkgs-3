From: "tengkuizdihar" <tengkuizdihar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treedome: 0.6.1 -> 0.7.0
Date: Thu, 31 Dec 2026 14:33:43 +0000
Message-ID: <609846.patch.9ed07f96dd06@nixpkgs.nixlore.dev>
In-Reply-To: <609846@nixpkgs.nixlore.dev>
References: <609846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609846/commits/9ed07f96dd06784ec229dcffcc88e6e74e0ec384
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treedome/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
index 9fd4b986f777..bb88e6d4d73a 100644
--- a/pkgs/by-name/tr/treedome/package.nix
+++ b/pkgs/by-name/tr/treedome/package.nix
@@ -19,21 +19,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "treedome";
-  version = "0.6.1";
+  version = "0.7.0";
 
   src = fetchFromCodeberg {
     owner = "solver-orgz";
     repo = "treedome";
     rev = finalAttrs.version;
-    hash = "sha256-qa87pgNHGRhP1G4TEFHYrkiJ9AHWG7PUdgxEF4X9EM8=";
+    hash = "sha256-IIx9O//bFmREre8TXWVdA/dCxPcG+1j0/BPyleQf3ik=";
     fetchLFS = true;
   };
 
-  cargoHash = "sha256-Rg65BiHQF7bBBCtc5F+gY31yhcuI0+IDfxr3pFmxT+w=";
+  cargoHash = "sha256-cwGMS5A1JemhmDM8KWntqu6eS+ot058hxTndzZ1xV9k=";
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-Q0xsi1xymQne6qN0oxm4YkaDLnGL17iuj70CTdQlxzM=";
+    hash = "sha256-gWTb1jXPWx3JZ0g8qAVPRygxz+/sRkk7dczbG1zZ/V8=";
   };
 
   postPatch = ''
