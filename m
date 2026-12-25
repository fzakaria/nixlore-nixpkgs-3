From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taze: update GH org
Date: Fri, 25 Dec 2026 16:12:41 +0000
Message-ID: <607277.patch.07163ee80a58@nixpkgs.nixlore.dev>
In-Reply-To: <607277@nixpkgs.nixlore.dev>
References: <607277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607277/commits/07163ee80a5879cf62057fac7cfc0874de42a4e3
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taze/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/taze/package.nix b/pkgs/by-name/ta/taze/package.nix
index ea66e1aa935f..79f6d9f1b782 100644
--- a/pkgs/by-name/ta/taze/package.nix
+++ b/pkgs/by-name/ta/taze/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "21.3.0";
 
   src = fetchFromGitHub {
-    owner = "antfu-collective";
+    owner = "made-in-common";
     repo = "taze";
     tag = "v${finalAttrs.version}";
     hash = "sha256-ZKA1b8r/THz+0+TZ31oT11gq9JryB7yM0KT6zu3umQQ=";
@@ -63,8 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Modern cli tool that keeps your deps fresh";
-    homepage = "https://github.com/antfu-collective/taze";
-    changelog = "https://github.com/antfu-collective/taze/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/made-in-common/taze";
+    changelog = "https://github.com/made-in-common/taze/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ xiaoxiangmoe ];
     mainProgram = "taze";
