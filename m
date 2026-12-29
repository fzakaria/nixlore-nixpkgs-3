From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderkittens: 0-unstable-2026-09-12 -> 0-unstable-2026-12-22
Date: Tue, 29 Dec 2026 09:11:59 +0000
Message-ID: <608849.patch.7c3bedddea95@nixpkgs.nixlore.dev>
In-Reply-To: <608849@nixpkgs.nixlore.dev>
References: <608849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608849/commits/7c3bedddea95cb94e581b5b5cf53c9e1b45499f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thunderkittens/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thunderkittens/package.nix b/pkgs/by-name/th/thunderkittens/package.nix
index 64ea52b11dce..c5393826c27e 100644
--- a/pkgs/by-name/th/thunderkittens/package.nix
+++ b/pkgs/by-name/th/thunderkittens/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "thunderkittens";
-  version = "0-unstable-2026-09-12";
+  version = "0-unstable-2026-12-22";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -15,8 +15,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "HazyResearch";
     repo = "ThunderKittens";
-    rev = "67845f5fa48d05343dbbc1ba1403f11061f08d2d";
-    hash = "sha256-gtINdn4eqc65B6/zG0Qe/Kfaz/uq6tELldSwLtaqakI=";
+    rev = "c581269aed59c7c3ee1b54fa8b42f7bac563c343";
+    hash = "sha256-83czGPR4uKMcK9szF22rUdMZOuX+YJerOYO6nJsdTdw=";
   };
 
   dontBuild = true;
