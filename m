From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] got: Update URL used by nix-update-script
Date: Wed, 23 Dec 2026 20:20:51 +0000
Message-ID: <606617.patch.803624518e03@nixpkgs.nixlore.dev>
In-Reply-To: <606617@nixpkgs.nixlore.dev>
References: <606617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606617/commits/803624518e03b31e29a1f68df7c350c65825947b
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/got/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
index fafb4f0c7a4a..8d1d91ab77e1 100644
--- a/pkgs/by-name/go/got/package.nix
+++ b/pkgs/by-name/go/got/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script {
-      extraArgs = [ "--url=https://github.com/ThomasAdam/got-portable" ];
+      extraArgs = [ "--url=https://github.com/gameoftrees/got-portable" ];
     };
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
