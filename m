From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cht-sh: 0-unstable-2026-09-22 -> 0-unstable-2026-12-14
Date: Thu, 17 Dec 2026 08:59:44 +0000
Message-ID: <603593.patch.10c082da8898@nixpkgs.nixlore.dev>
In-Reply-To: <603593@nixpkgs.nixlore.dev>
References: <603593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603593/commits/10c082da8898a4c2d086cc6f2fdd4317560368a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cht-sh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/cht-sh/package.nix b/pkgs/by-name/ch/cht-sh/package.nix
index e5863c669e64..3cb5e2207538 100644
--- a/pkgs/by-name/ch/cht-sh/package.nix
+++ b/pkgs/by-name/ch/cht-sh/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "cht.sh";
-  version = "0-unstable-2026-09-22";
+  version = "0-unstable-2026-12-14";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -27,8 +27,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "chubin";
     repo = "cheat.sh";
-    rev = "06af0000259bde1a347da368225c5962d7ffed3e";
-    sha256 = "v9NpTSBMAYIt14jSAQJQAUsBUvVjRQDo6VUc2p1lwBE=";
+    rev = "daaf777ab6d56b9ab94bd5ad3111dcb0255cc46d";
+    sha256 = "/gQKsyriUNhAhIQXuS3t/vyO+Wlr707Os01pdDSl4eA=";
   };
 
   # Fix ".cht.sh-wrapped" in the help message
