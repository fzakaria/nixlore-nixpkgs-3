From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maptool: 1.18.9 -> 1.18.10
Date: Thu, 31 Dec 2026 10:05:57 +0000
Message-ID: <609766.patch.0500cd859f8c@nixpkgs.nixlore.dev>
In-Reply-To: <609766@nixpkgs.nixlore.dev>
References: <609766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609766/commits/0500cd859f8cf2e1cf7e8130e9540f4a61a25107
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maptool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maptool/package.nix b/pkgs/by-name/ma/maptool/package.nix
index b6782279b86d..bdd1c211e571 100644
--- a/pkgs/by-name/ma/maptool/package.nix
+++ b/pkgs/by-name/ma/maptool/package.nix
@@ -12,11 +12,11 @@
 }:
 let
   pname = "maptool";
-  version = "1.18.9";
+  version = "1.18.10";
   repoBase = "https://github.com/RPTools/maptool";
   src = fetchurl {
     url = "${repoBase}/releases/download/${version}/maptool-${version}-x86_64.pkg.tar.zst";
-    hash = "sha256-k7M2m1y+8zPzf3mrong8JCBv4S8B7PRz1lE5bu/ebk8=";
+    hash = "sha256-och4kl3zOv6hcMZho9jYtyLZrkkIgPO8ApTCa+oZtk0=";
   };
 
   meta = {
