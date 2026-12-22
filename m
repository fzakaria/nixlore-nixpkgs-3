From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ameba: 1.7.0 -> 1.7.1
Date: Tue, 22 Dec 2026 00:36:29 +0000
Message-ID: <605785.patch.d1f6e137f32d@nixpkgs.nixlore.dev>
In-Reply-To: <605785@nixpkgs.nixlore.dev>
References: <605785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605785/commits/d1f6e137f32dd9e0d6c2b91ce76e6fe4499d626c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/ameba/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/ameba/package.nix b/pkgs/by-name/am/ameba/package.nix
index dc328869b896..69c373359ee3 100644
--- a/pkgs/by-name/am/ameba/package.nix
+++ b/pkgs/by-name/am/ameba/package.nix
@@ -9,13 +9,13 @@ let
 in
 crystal.buildCrystalPackage rec {
   pname = "ameba";
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "crystal-ameba";
     repo = "ameba";
     tag = "v${version}";
-    hash = "sha256-P2XirYKxq3Y6cjK5O013fPzag9uWR9jdetlLxX70ji4=";
+    hash = "sha256-4Do3KNb4+msAdDCCwYa5/YQgGCihhOO+VDuys6ZKAS4=";
   };
 
   format = "make";
