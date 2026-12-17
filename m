From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] star-history: 1.0.35 -> 1.0.36
Date: Thu, 17 Dec 2026 22:28:51 +0000
Message-ID: <603977.patch.8e6051b39a03@nixpkgs.nixlore.dev>
In-Reply-To: <603977@nixpkgs.nixlore.dev>
References: <603977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603977/commits/8e6051b39a030f7d3fa670920bc89ff17c3dd5b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/star-history/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/star-history/package.nix b/pkgs/by-name/st/star-history/package.nix
index 6413c77b310d..171444a9a3c3 100644
--- a/pkgs/by-name/st/star-history/package.nix
+++ b/pkgs/by-name/st/star-history/package.nix
@@ -9,14 +9,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "star-history";
-  version = "1.0.35";
+  version = "1.0.36";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-vGFbH4Y3bkmFwoO05bkU6UwrfMz1RsyLTf+W+OGLzR4=";
+    hash = "sha256-KylRCzoSFk8q7mh/mnVOpcDD5bWzjlYuiAit2MqhjRY=";
   };
 
-  cargoHash = "sha256-66M1fTL+QjAvmMWH3VZ4kWBeBhLb7yUvjjCW2qOHGWw=";
+  cargoHash = "sha256-gd6seju1qub7VEZpsisfAUgwDBe1HLOWKVTmol1aVWA=";
 
   nativeBuildInputs = [ pkg-config ];
 
