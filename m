From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gomuks-desktop: fix build for gomuks 26.12
Date: Wed, 16 Dec 2026 22:56:14 +0000
Message-ID: <603442.patch.edcb0eae9345@nixpkgs.nixlore.dev>
In-Reply-To: <603442@nixpkgs.nixlore.dev>
References: <603442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603442/commits/edcb0eae9345097b7b4914db5857291d27b265da
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0331c97a83062846d2a56d2eadee437f3a3f53f1)
---
 pkgs/by-name/go/gomuks-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gomuks-desktop/package.nix b/pkgs/by-name/go/gomuks-desktop/package.nix
index 7b8ea3832020..2942eb3ff067 100644
--- a/pkgs/by-name/go/gomuks-desktop/package.nix
+++ b/pkgs/by-name/go/gomuks-desktop/package.nix
@@ -26,7 +26,7 @@ buildNpmPackage (finalAttrs: {
   npmBuildScript = "package";
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-3y8DJhEvqrOepCPvHJ7f7+hL0+Qxt45Xb7iCKUnoVqk=";
+  npmDepsHash = "sha256-mHqP2nJOWkN2kkSyKxcS/b/EJQR0F3Gv/qfky3vuWMM=";
 
   patches = [
     # allow specifying location of icons and gomuks-web binary at runtime
