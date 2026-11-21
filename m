From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] killport: 2.0.2 -> 2.0.3
Date: Sat, 21 Nov 2026 12:32:27 +0000
Message-ID: <591265.patch.ea15d79bfde3@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/ea15d79bfde34824b68b487c0ed5fc849e48e626
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/killport/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/killport/package.nix b/pkgs/by-name/ki/killport/package.nix
index 7416ea96d0f7..b8461a514f0b 100644
--- a/pkgs/by-name/ki/killport/package.nix
+++ b/pkgs/by-name/ki/killport/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "killport";
-  version = "2.0.2";
+  version = "2.0.3";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-m2+rlVLmEODfGuY+pdhQRGLjDP3yBfu33VhYXMMSUEg=";
+    hash = "sha256-KCFTs4MtGzF+uwtARusAXRv7bqC8XmumJMgz3MJJkFo=";
   };
 
-  cargoHash = "sha256-V3VWy+bAKeynod2u4eEJyywGAX4ASoNgRmiTe/ju1GU=";
+  cargoHash = "sha256-5qkCFiN+S0Jk6i0f0tkfo2lhxfY7D2qYlsGdqCkuFqs=";
 
   nativeBuildInputs = [ rustPlatform.bindgenHook ];
 
