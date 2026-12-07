From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-fonts: 0-unstable-2026-11-26 -> 0-unstable-2026-12-17
Date: Mon, 07 Dec 2026 02:43:04 +0000
Message-ID: <598564.patch.475bf873d1ac@nixpkgs.nixlore.dev>
In-Reply-To: <598564@nixpkgs.nixlore.dev>
References: <598564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598564/commits/475bf873d1ac59ac61b124942ab29389b81a3891
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-fonts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-fonts/package.nix b/pkgs/by-name/go/google-fonts/package.nix
index 937024768294..2cabd83c0662 100644
--- a/pkgs/by-name/go/google-fonts/package.nix
+++ b/pkgs/by-name/go/google-fonts/package.nix
@@ -8,7 +8,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "google-fonts";
-  version = "0-unstable-2026-11-26";
+  version = "0-unstable-2026-12-17";
 
   # Adobe Blank is split out in a separate output,
   # because it causes crashes with `libfontconfig`.
@@ -21,8 +21,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "google";
     repo = "fonts";
-    rev = "5026800714d07231937d92eb4cceabf06e05d74e";
-    hash = "sha256-fSyJ+yJOQbN+bW3sxWRtFACe7zv6nPUobrFof6KEoYo=";
+    rev = "731277002495d04cd9790f1ae3eddd88ec55a887";
+    hash = "sha256-Li45UCJSGl9g7B0yC+ra+WM1zDs9kG/LQJvgfgNM5Ew=";
   };
 
   postPatch = ''
