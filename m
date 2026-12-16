From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyjournal: 0.8.8 -> 0.8.9
Date: Wed, 16 Dec 2026 14:55:36 +0000
Message-ID: <603228.patch.18b1c173f1b1@nixpkgs.nixlore.dev>
In-Reply-To: <603228@nixpkgs.nixlore.dev>
References: <603228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603228/commits/18b1c173f1b1c9907b5eafc9587f72fbd7fa506c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyjournal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lazyjournal/package.nix b/pkgs/by-name/la/lazyjournal/package.nix
index d135b28565fa..aad14b74ba6e 100644
--- a/pkgs/by-name/la/lazyjournal/package.nix
+++ b/pkgs/by-name/la/lazyjournal/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 let
-  version = "0.8.8";
+  version = "0.8.9";
 in
 buildGoModule {
   pname = "lazyjournal";
@@ -15,10 +15,10 @@ buildGoModule {
     owner = "Lifailon";
     repo = "lazyjournal";
     tag = version;
-    hash = "sha256-WWBOfBV+pFnqn4Q/RxcuHbZS7KIiNo+Pz71fW54m1Dc=";
+    hash = "sha256-uK12KxHA6WRZ6sM9AXHr6aP5tDpPa8fCDCgg1zLgHEU=";
   };
 
-  vendorHash = "sha256-aZc8UVxOcQnHJbCooAVv5x97joTWrddBFX7zY4x+ilo=";
+  vendorHash = "sha256-Dkk59riycERsDhS/ubZeWWcF0eco3lsgBdPi2YKfr68=";
 
   ldflags = [
     "-s"
