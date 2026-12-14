From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-json: 4.7.3 -> 4.8.0
Date: Mon, 14 Dec 2026 13:19:07 +0000
Message-ID: <602318.patch.306a4aa95773@nixpkgs.nixlore.dev>
In-Reply-To: <602318@nixpkgs.nixlore.dev>
References: <602318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602318/commits/306a4aa9577332507b5a1b550462d65854af910d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-json/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-json/package.nix b/pkgs/by-name/gu/guile-json/package.nix
index ba3849e3c356..5f01fbdbc570 100644
--- a/pkgs/by-name/gu/guile-json/package.nix
+++ b/pkgs/by-name/gu/guile-json/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-json";
-  version = "4.7.3";
+  version = "4.8.0";
 
   src = fetchurl {
     url = "mirror://savannah/guile-json/guile-json-${finalAttrs.version}.tar.gz";
-    hash = "sha256-OLoEjtKdEvBbMsWy+3pReVxEi0HkA6Kxty/wA1gX84g=";
+    hash = "sha256-nJGWiK/u0Mxl8WFE/Zrnur2CDq/lEMiQJZYALYT9GE0=";
   };
 
   __structuredAttrs = true;
