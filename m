From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] air: 1.67.5 -> 1.67.7
Date: Thu, 17 Dec 2026 11:50:18 +0000
Message-ID: <603650.patch.344585728d66@nixpkgs.nixlore.dev>
In-Reply-To: <603650@nixpkgs.nixlore.dev>
References: <603650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603650/commits/344585728d666fd7db7865b8519b29eb23daf676
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/air/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/air/package.nix b/pkgs/by-name/ai/air/package.nix
index 4e256fd1b3f5..997e323c1cb5 100644
--- a/pkgs/by-name/ai/air/package.nix
+++ b/pkgs/by-name/ai/air/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "air";
-  version = "1.67.5";
+  version = "1.67.7";
 
   src = fetchFromGitHub {
     owner = "air-verse";
     repo = "air";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wBMIeejbGBHc1w2Nijf+x5wHvELK2tz3vApZGxgFYKw=";
+    hash = "sha256-DTPIUR5dNgFxyrFlDv+oecQ/8MIDhov/X/JirM35Pa8=";
   };
 
   vendorHash = "sha256-R195hxsjWdl4XeHRpnxs/r+hORNFtyHoQRf8cKeEAiY=";
