From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plus42: 1.5.5 -> 1.5.7
Date: Tue, 29 Dec 2026 06:19:12 +0000
Message-ID: <608822.patch.92da60cfa588@nixpkgs.nixlore.dev>
In-Reply-To: <608822@nixpkgs.nixlore.dev>
References: <608822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608822/commits/92da60cfa588522028ba56b8986ba9b14b1914c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plus42/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plus42/package.nix b/pkgs/by-name/pl/plus42/package.nix
index c69a52db70c7..476e5cd3023d 100644
--- a/pkgs/by-name/pl/plus42/package.nix
+++ b/pkgs/by-name/pl/plus42/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "plus42";
-  version = "1.5.5";
+  version = "1.5.7";
 
   src = fetchurl {
     url = "https://thomasokken.com/plus42/upstream/plus42-upstream-${finalAttrs.version}.tgz";
-    hash = "sha256-kxtAAoTfzLUNyc+I9qHNq34MhVE7YITIQV0IZ64dp/s=";
+    hash = "sha256-+FDBhMpE4qTedlR3Fs7kFjl/OXpvXKhty3R/2qiaho8=";
   };
 
   nativeBuildInputs = [
