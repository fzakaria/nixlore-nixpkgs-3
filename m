From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixi: 0.86.0 -> 0.87.0
Date: Mon, 21 Dec 2026 22:24:50 +0000
Message-ID: <605744.patch.0608f57f5ba2@nixpkgs.nixlore.dev>
In-Reply-To: <605744@nixpkgs.nixlore.dev>
References: <605744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605744/commits/0608f57f5ba27d9fb2e954525a1d7c81e913d2bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index 8b9acb380bfe..dce05496c4ac 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pixi";
-  version = "0.86.0";
+  version = "0.87.0";
 
   src = fetchFromGitHub {
     owner = "prefix-dev";
     repo = "pixi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ssuqjg7SBE7v7On9SNqhO2S+zAFbG5w6VUSqo1GdAfU=";
+    hash = "sha256-HFj9298fW5GvTF/+Nd3f9RmcvTpuTRiRQaC+kOamibI=";
   };
 
-  cargoHash = "sha256-n8c/9wTijkbPpwHHKvKJ/dbEynbQ/mt8sWujsIOcHFo=";
+  cargoHash = "sha256-1caMFh6gWxVoyE4w/guRUt3W0aEq9GyGG7Rw8U7I2PI=";
 
   nativeBuildInputs = [
     pkg-config
