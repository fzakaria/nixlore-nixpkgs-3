From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uftpd: 2.17 -> 2.18
Date: Mon, 28 Dec 2026 12:55:10 +0000
Message-ID: <608468.patch.44e648e581e0@nixpkgs.nixlore.dev>
In-Reply-To: <608468@nixpkgs.nixlore.dev>
References: <608468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608468/commits/44e648e581e05db8c30bacb771e54a8acb985799
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/uftpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uf/uftpd/package.nix b/pkgs/by-name/uf/uftpd/package.nix
index 318360f3d527..5e2382fb3464 100644
--- a/pkgs/by-name/uf/uftpd/package.nix
+++ b/pkgs/by-name/uf/uftpd/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uftpd";
-  version = "2.17";
+  version = "2.18";
 
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "uftpd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cTWE4+lao+GF1X2raT9wxBMAcJPfGy75SPQDMu34QGw=";
+    hash = "sha256-46BtiLrUkTTX6/I+3aDffjD2AFgXx64TudBl/7ubSGs=";
   };
 
   nativeBuildInputs = [
