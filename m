From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/5]_kdePackages.qtutilities:_6.22.2_=E2=86=92_6.24.0?=
Date: Tue, 15 Dec 2026 13:05:59 +0000
Message-ID: <602766.patch.bfec27bdcc9c@nixpkgs.nixlore.dev>
In-Reply-To: <602766@nixpkgs.nixlore.dev>
References: <602766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602766/commits/bfec27bdcc9ccd3ec037437bb104c8ef85097355
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215130559.XtcjN7DVb5I-D8oZ2bsPgGB7lJsW80FN875IdecjU_g@z>

(cherry picked from commit 798abd2f9c563d0fbe5ee20041d2047780b21b3c)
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
