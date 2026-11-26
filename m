From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] tenv: 4.16.4 -> 4.16.9
Date: Thu, 26 Nov 2026 14:40:58 +0000
Message-ID: <593662.patch.52b73027d2de@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/52b73027d2deaf485cd64c540866a6c3dbfa0577
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144058.DFGCqvmJp5YxeHzV5u6E245WsDwCn-WlZQ3zNxPigxo@z>

---
 pkgs/by-name/te/tenv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
index f13b64f37023..27ec1a08e2bd 100644
--- a/pkgs/by-name/te/tenv/package.nix
+++ b/pkgs/by-name/te/tenv/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tenv";
-  version = "4.16.4";
+  version = "4.16.9";
 
   src = fetchFromGitHub {
     owner = "tofuutils";
     repo = "tenv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bb0FzcjWnapFEjaQBX5u1Amny6cBDy5sj4Lr02ZbHJA=";
+    hash = "sha256-9ypMB9cCqCpqh/8xd/cp38qyGqaIiCYG+2HKqk94mOI=";
   };
 
   vendorHash = "sha256-HRBkamzY1SPC/Wz+z2aXzwOwniWE90PbIH2GRee3Y3I=";
