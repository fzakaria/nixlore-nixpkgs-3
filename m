From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prusa-slicer: adopt by eclairevoyant
Date: Sat, 26 Dec 2026 04:12:38 +0000
Message-ID: <607502.patch.59f5793b3533@nixpkgs.nixlore.dev>
In-Reply-To: <607502@nixpkgs.nixlore.dev>
References: <607502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607502/commits/59f5793b35339adf517264724f94af4fc9fa7067
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prusa-slicer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index d587ff52f270..17672809e046 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -272,6 +272,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/prusa3d/PrusaSlicer/releases/tag/version_${finalAttrs.version}";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
+      eclairevoyant
       tweber
       AAAAAASomeThingsFailToEvaluate
       fliegendewurst
