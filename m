From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/81] cyclone: 0.9.4 -> 0.9.6
Date: Sat, 26 Dec 2026 17:02:28 +0000
Message-ID: <607698.patch.90b90fb3210b@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/90b90fb3210b5a76828fffaa924544ae654cd861
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclone/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyclone/package.nix b/pkgs/by-name/cy/cyclone/package.nix
index 05031e506d3d..10f2b5c08f41 100644
--- a/pkgs/by-name/cy/cyclone/package.nix
+++ b/pkgs/by-name/cy/cyclone/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cyclone";
-  version = "0.9.4";
+  version = "0.9.6";
 
   src = fetchFromGitHub {
     owner = "porres";
     repo = "pd-cyclone";
     tag = "cyclone_${finalAttrs.version}";
-    hash = "sha256-4XD7dFrY/l7En2RwQs60Glqy3j56ormJWTgCI0t8N+w=";
+    hash = "sha256-HmUgouIMU3dmIgu7Odizvg182hKe+ReZ8/h8PAESDFc=";
   };
 
   buildInputs = [ puredata ];
