From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adaptivecppWithCuda: 25.10.0 -> 26.10.0
Date: Mon, 21 Dec 2026 21:49:49 +0000
Message-ID: <605729.patch.0cba05c31b44@nixpkgs.nixlore.dev>
In-Reply-To: <605729@nixpkgs.nixlore.dev>
References: <605729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605729/commits/0cba05c31b44c5745a41e8df28620d15bf0e9a0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adaptivecpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adaptivecpp/package.nix b/pkgs/by-name/ad/adaptivecpp/package.nix
index bc3f3247f8a4..95cea02ec825 100644
--- a/pkgs/by-name/ad/adaptivecpp/package.nix
+++ b/pkgs/by-name/ad/adaptivecpp/package.nix
@@ -28,7 +28,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "adaptivecpp";
-  version = "25.10.0";
+  version = "26.10.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "AdaptiveCpp";
     repo = "AdaptiveCpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z3YuBtR6TVCLQHZCA88oA5N10SnLATVv0/cvb8xwZWs=";
+    hash = "sha256-2vWAROynDguPXPV6HejQwCwDS18VgmiKbtn0RcYQ3Sg=";
   };
 
   # do not use old FindCUDA cmake module
