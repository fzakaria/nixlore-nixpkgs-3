From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhighscore: 0-unstable-2026-04-01 -> 0-unstable-2026-11-17
Date: Fri, 18 Dec 2026 08:12:26 +0000
Message-ID: <604095.patch.20b672daa896@nixpkgs.nixlore.dev>
In-Reply-To: <604095@nixpkgs.nixlore.dev>
References: <604095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604095/commits/20b672daa896731280eaf9e9fb2b750b090b1803
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhighscore/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libhighscore/package.nix b/pkgs/by-name/li/libhighscore/package.nix
index 89e0e2aa6fa8..31e2ee9060e7 100644
--- a/pkgs/by-name/li/libhighscore/package.nix
+++ b/pkgs/by-name/li/libhighscore/package.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation {
   pname = "libhighscore";
-  version = "0-unstable-2026-04-01";
+  version = "0-unstable-2026-11-17";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "alicem";
     repo = "libhighscore";
-    rev = "a2fcebc004be977f45ecbe40e94a85d0c1690f43";
-    hash = "sha256-npJDapediUTpDgevwfsEskEWSObPD/0ERFL0JWzAvM0=";
+    rev = "aa61c39a2212d392c7e61692d797bf2073a309be";
+    hash = "sha256-W0zt7mAC2oFnr9C7lFBpxykeTb6M5Wax7r1hZX2tDvU=";
   };
 
   nativeBuildInputs = [
