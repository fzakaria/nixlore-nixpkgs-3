From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amethyst-mod-manager: 2.6.5 -> 2.6.6
Date: Mon, 21 Dec 2026 14:31:56 +0000
Message-ID: <605564.patch.fae83544c178@nixpkgs.nixlore.dev>
In-Reply-To: <605564@nixpkgs.nixlore.dev>
References: <605564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605564/commits/fae83544c178ffe88c618ac6cf3bc63ae299674f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ChrisDKN/Amethyst-Mod-Manager/releases/tag/v2.6.6
Diff: https://github.com/ChrisDKN/Amethyst-Mod-Manager/compare/v2.6.5...v2.6.6
---
 pkgs/by-name/am/amethyst-mod-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index 1fa7a36a4092..4491c94a25a1 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -32,13 +32,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "amethyst-mod-manager";
-  version = "2.6.5";
+  version = "2.6.6";
 
   src = fetchFromGitHub {
     owner = "ChrisDKN";
     repo = "Amethyst-Mod-Manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lSDqMeDeZipIyacO2iGoZQbIUF0R/1hwsZuoc5YuoKg=";
+    hash = "sha256-YuXr2qsG0dYBf2DEjYdnaPs+yRWhWpjppPYI1DUvVjA=";
   };
 
   patches = [
