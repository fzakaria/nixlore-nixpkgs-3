From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: 0.65.8 -> 0.66.3
Date: Sun, 13 Dec 2026 19:56:10 +0000
Message-ID: <601984.patch.55fa49b7189d@nixpkgs.nixlore.dev>
In-Reply-To: <601984@nixpkgs.nixlore.dev>
References: <601984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601984/commits/55fa49b7189d782ccff129f3d082b21196913c3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metabase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metabase/package.nix b/pkgs/by-name/me/metabase/package.nix
index 827502342998..0c18960bdbb8 100644
--- a/pkgs/by-name/me/metabase/package.nix
+++ b/pkgs/by-name/me/metabase/package.nix
@@ -12,11 +12,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "metabase";
-  version = "0.65.8";
+  version = "0.66.3";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${finalAttrs.version}/metabase.jar";
-    hash = "sha256-dSIcKvOPniB28h55rfL9tDXcb5hOfZYDupbXxkQDil0=";
+    hash = "sha256-MKiWk7BunszajiaVAn3gO89M2zt1NEubge0VxAUsi64=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
