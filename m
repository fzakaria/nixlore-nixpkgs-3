From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] ompl: adjust homepage
Date: Thu, 05 Nov 2026 21:30:56 +0000
Message-ID: <583792.patch.e770d1a54c60@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/e770d1a54c60c2f174db371e8fd401bf8d257d60
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/ompl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/om/ompl/package.nix b/pkgs/by-name/om/ompl/package.nix
index e6afdaba7f93..14351ccddd0d 100644
--- a/pkgs/by-name/om/ompl/package.nix
+++ b/pkgs/by-name/om/ompl/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Library of sampling-based motion algorithms for robotics";
-    homepage = "https://github.com/ompl/ompl";
+    homepage = "https://ompl.kavrakilab.org/";
     changelog = "https://github.com/ompl/ompl/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.evanwporter ];
