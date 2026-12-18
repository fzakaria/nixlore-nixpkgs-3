From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 342 -> 343
Date: Fri, 18 Dec 2026 21:39:05 +0000
Message-ID: <604417.patch.80f12272613f@nixpkgs.nixlore.dev>
In-Reply-To: <604417@nixpkgs.nixlore.dev>
References: <604417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604417/commits/80f12272613f3d5f1e321d3a69b2c2bb1e5619dd
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://diffoscope.org/news/diffoscope-343-released/
---
 pkgs/by-name/di/diffoscope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 138092acac5e..91548069110e 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -112,12 +112,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "342";
+  version = "343";
   pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-BOP6fM8nlTwkCqh6Elod5TggTIgM5nBHaQFuBDOd3ls=";
+    hash = "sha256-j3SVhKVBQzIPdMEJx2LyIQnJa0rAR1IGggjzT2RG+8w=";
   };
 
   outputs = [
