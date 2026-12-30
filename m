From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aztfexport: 0.21.0 -> 0.21.1
Date: Wed, 30 Dec 2026 02:24:07 +0000
Message-ID: <609246.patch.cd4732010390@nixpkgs.nixlore.dev>
In-Reply-To: <609246@nixpkgs.nixlore.dev>
References: <609246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609246/commits/cd4732010390c48cfbcd41020c68c3bc7e5700c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/aztfexport/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/aztfexport/package.nix b/pkgs/by-name/az/aztfexport/package.nix
index f48ca1a6a045..159cb637e2da 100644
--- a/pkgs/by-name/az/aztfexport/package.nix
+++ b/pkgs/by-name/az/aztfexport/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "aztfexport";
-  version = "0.21.0";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "aztfexport";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2MK+2EFUXYdU2wfCJ4t3qP6G44vqQCL6HmxlD1sFShQ=";
+    hash = "sha256-QD0DI876yzAt/1uVbKw1EWR4ERAonTCYbvtK54IEkO8=";
   };
 
   vendorHash = "sha256-cbhAtX3CNJSRJTqwyI0lgRqrPuBvlqVnuLAcA73ZfXE=";
