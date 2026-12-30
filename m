From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdns-scanner: 1.0.2 -> 1.0.3
Date: Wed, 30 Dec 2026 00:19:42 +0000
Message-ID: <609211.patch.4bd4c11dc783@nixpkgs.nixlore.dev>
In-Reply-To: <609211@nixpkgs.nixlore.dev>
References: <609211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609211/commits/4bd4c11dc783b003b1dde4dd83766ed0c4742ea3
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdns-scanner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdns-scanner/package.nix b/pkgs/by-name/md/mdns-scanner/package.nix
index 9e72b89f56a1..ac8a2f35809f 100644
--- a/pkgs/by-name/md/mdns-scanner/package.nix
+++ b/pkgs/by-name/md/mdns-scanner/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdns-scanner";
-  version = "1.0.2";
+  version = "1.0.3";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "CramBL";
     repo = "mdns-scanner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c0drOHnwkCPeThmmJZuR+gMpcYnjNAduhT6h5SAmTdE=";
+    hash = "sha256-6GA8+LkrK0jVE5fbDf6MfQ5VVxhcywAl1TYBIqSGPvI=";
   };
 
-  cargoHash = "sha256-KhoUU79X/qNNlqw2RsjqJBdvqRAVv+XL13b8Bd2OQgE=";
+  cargoHash = "sha256-UWX76Lkp26Wy/HjxZF7R4kVUlNmF2uXHjB2QjBOc4+4=";
 
   passthru.updateScript = nix-update-script { };
 
