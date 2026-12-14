From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.qtutilities: 6.22.2 -> 6.24.0
Date: Mon, 14 Dec 2026 11:30:47 +0000
Message-ID: <602288.patch.77c2a80af4ff@nixpkgs.nixlore.dev>
In-Reply-To: <602288@nixpkgs.nixlore.dev>
References: <602288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602288/commits/77c2a80af4ff110e5f8c5eec7e02faca8b0d4fa9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qtutilities/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qtutilities/default.nix b/pkgs/development/libraries/qtutilities/default.nix
index 6e1e9b1e6219..01fb29c713fd 100644
--- a/pkgs/development/libraries/qtutilities/default.nix
+++ b/pkgs/development/libraries/qtutilities/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtutilities";
-  version = "6.22.2";
+  version = "6.24.0";
 
   src = fetchFromGitHub {
     owner = "Martchus";
     repo = "qtutilities";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jxs8W1/QMWaupNDZT10GN2Eg0lEanHzWSTm4B+h38uA=";
+    hash = "sha256-zxBHqiApYz+HqO8lumdKAlHP0lfBV6oqX0LddwDpbVc=";
   };
 
   nativeBuildInputs = [
