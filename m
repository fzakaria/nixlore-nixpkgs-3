From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rayburst: 4.1.3 -> 4.1.4
Date: Sun, 20 Dec 2026 19:13:28 +0000
Message-ID: <605172.patch.e943b4a0b64b@nixpkgs.nixlore.dev>
In-Reply-To: <605172@nixpkgs.nixlore.dev>
References: <605172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605172/commits/e943b4a0b64bc5fa169e80586087100a0458bf11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rayburst/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/rayburst/package.nix b/pkgs/by-name/ra/rayburst/package.nix
index 18f9ae3d4844..f45f035d8e38 100644
--- a/pkgs/by-name/ra/rayburst/package.nix
+++ b/pkgs/by-name/ra/rayburst/package.nix
@@ -29,16 +29,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rayburst";
-  version = "4.1.3";
+  version = "4.1.4";
 
   src = fetchFromGitHub {
     owner = "AnInsomniacy";
     repo = "rayburst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Md0NOlT0cNcY0pToEaXVpHa/DdhcjbTwhYJB432Geyw=";
+    hash = "sha256-TfGCkAsvYO7ifgJopWwlVMZEy7/OWmju0J8dN5oEl2A=";
   };
 
-  cargoHash = "sha256-NJnlI/Br4h/ch0+qU7Ei2xHUtxrKQt+Kq3CjaIfW7Nw=";
+  cargoHash = "sha256-3dQPaBmnNoT90u7e2vRblsiujrOL70zryl1EEE2vFcM=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
@@ -47,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       src
       ;
     inherit pnpm;
-    hash = "sha256-S7xM5GLxQahOk1Mpter2kCkSxyntfN1tEexGJSRjhLE=";
+    hash = "sha256-azHfgUByBqAecTGd9TJYUcUwKP2FF/sgUhmwaeK5EA0=";
     fetcherVersion = 4;
   };
 
