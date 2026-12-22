From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcpc: 0.53.0 -> 0.54.0
Date: Tue, 22 Dec 2026 05:22:56 +0000
Message-ID: <605859.patch.2bb98ba466bb@nixpkgs.nixlore.dev>
In-Reply-To: <605859@nixpkgs.nixlore.dev>
References: <605859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605859/commits/2bb98ba466bb9d2a43f8c68e90aadeefddb5ea13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xc/xcpc/package.nix b/pkgs/by-name/xc/xcpc/package.nix
index e1fd830df922..e659308e99ae 100644
--- a/pkgs/by-name/xc/xcpc/package.nix
+++ b/pkgs/by-name/xc/xcpc/package.nix
@@ -11,14 +11,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.53.0";
+  version = "0.54.0";
   pname = "xcpc";
 
   src = fetchFromGitHub {
     owner = "ponceto";
     repo = "xcpc-emulator";
     rev = "xcpc-${finalAttrs.version}";
-    hash = "sha256-v4ReecpOynlGFNax+Z0Vng5wqvT92fdPr2fSZfbDeRU=";
+    hash = "sha256-F4EWempsFb4WUpd9aL/PapSsoahG2MmQhiajx/c+qGg=";
   };
 
   nativeBuildInputs = [
