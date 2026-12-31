From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-goblins: 0.18.0 -> 0.19.0
Date: Thu, 31 Dec 2026 00:43:58 +0000
Message-ID: <609648.patch.88ad1694b4f1@nixpkgs.nixlore.dev>
In-Reply-To: <609648@nixpkgs.nixlore.dev>
References: <609648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609648/commits/88ad1694b4f1aa681ce507f720c12c527fb505e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-goblins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-goblins/package.nix b/pkgs/by-name/gu/guile-goblins/package.nix
index c5edf4608197..055fa1f2eaba 100644
--- a/pkgs/by-name/gu/guile-goblins/package.nix
+++ b/pkgs/by-name/gu/guile-goblins/package.nix
@@ -12,11 +12,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-goblins";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchurl {
     url = "https://spritely.institute/files/releases/guile-goblins/guile-goblins-${finalAttrs.version}.tar.gz";
-    hash = "sha256-KrgWQOV9PpfoSi0KcxDrZdzxR1AD9PODpSfhylEART4=";
+    hash = "sha256-t4hn+1SYJNDWlnkeCaBrsjRc/FEelJzwNa4F9pewty8=";
   };
 
   strictDeps = true;
