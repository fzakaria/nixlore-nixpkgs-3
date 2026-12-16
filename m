From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sql-formatter: 15.10.0 -> 15.10.1
Date: Wed, 16 Dec 2026 04:25:21 +0000
Message-ID: <603050.patch.c9f0b3d470e9@nixpkgs.nixlore.dev>
In-Reply-To: <603050@nixpkgs.nixlore.dev>
References: <603050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603050/commits/c9f0b3d470e96ca74ff94409f72673e646918f95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sql-formatter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sql-formatter/package.nix b/pkgs/by-name/sq/sql-formatter/package.nix
index fb2c962aaee2..0223595284c5 100644
--- a/pkgs/by-name/sq/sql-formatter/package.nix
+++ b/pkgs/by-name/sq/sql-formatter/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sql-formatter";
-  version = "15.10.0";
+  version = "15.10.1";
 
   src = fetchFromGitHub {
     owner = "sql-formatter-org";
     repo = "sql-formatter";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QNTA0UfbE7aVoDXuFj5RheaLkbjjWc923OXjO/JR4vU=";
+    hash = "sha256-gPGZ+SM/caGYyOyPevkCaGF76cnOHmN6s/zT9ONbOBo=";
   };
 
   pnpmDeps = fetchPnpmDeps {
