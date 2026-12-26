From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/81] eduke32: 0-unstable-2026-11-26 -> 0-unstable-2026-12-12
Date: Sat, 26 Dec 2026 17:02:18 +0000
Message-ID: <607698.patch.818b69e7b1fb@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/818b69e7b1fb90be38b218859a848376b36e1615
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduke32/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index 64fd056fff3d..67e7faa0470f 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -27,14 +27,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "eduke32";
-  version = "0-unstable-2026-11-26";
+  version = "0-unstable-2026-12-12";
 
   src = fetchFromGitLab {
     domain = "voidpoint.io";
     owner = "terminx";
     repo = "eduke32";
-    rev = "0baaeaab4d4169e6842a45002298b4458aff49a0";
-    hash = "sha256-oy/kGIXkVw6II/RMy+P79dw75iAevCggaTojgqQp36o=";
+    rev = "1ca05156a456ee0a60a6a0cb1c73c814369bea8c";
+    hash = "sha256-GBpewScV3yxEqWdpqqELKAiTUvIxWWCkR9f5XYSyFns=";
     deepClone = true;
     leaveDotGit = true;
     postFetch = ''
