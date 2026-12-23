From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desync: 1.3.0 -> 1.3.1
Date: Wed, 23 Dec 2026 16:04:53 +0000
Message-ID: <606532.patch.173744029e65@nixpkgs.nixlore.dev>
In-Reply-To: <606532@nixpkgs.nixlore.dev>
References: <606532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606532/commits/173744029e6521877669fb3454c010718997177b
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desync/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
index 3254b4def33f..b3e03e0e4272 100644
--- a/pkgs/by-name/de/desync/package.nix
+++ b/pkgs/by-name/de/desync/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "desync";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "folbricht";
     repo = "desync";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pdeqLoXrdCqt3Qy0Bdfbd4K67T401XW1JFwgMTIQHq0=";
+    hash = "sha256-Cey28Dhn/7JMAKcdDpGaJcDCd+jYYyJjPa6mX8up7b0=";
   };
 
   vendorHash = "sha256-oCZ31aii9HFbhSJpaNibKUIsINMadElUmUCYpa6z8KM=";
