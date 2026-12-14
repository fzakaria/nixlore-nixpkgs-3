From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dos2unix: 7.5.7 -> 7.5.8
Date: Mon, 14 Dec 2026 09:00:31 +0000
Message-ID: <602242.patch.c377457a2cf4@nixpkgs.nixlore.dev>
In-Reply-To: <602242@nixpkgs.nixlore.dev>
References: <602242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602242/commits/c377457a2cf443c73d08b9f6b00c754572651a5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dos2unix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dos2unix/package.nix b/pkgs/by-name/do/dos2unix/package.nix
index c18c745bcaa6..e33f5dd0ac78 100644
--- a/pkgs/by-name/do/dos2unix/package.nix
+++ b/pkgs/by-name/do/dos2unix/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dos2unix";
-  version = "7.5.7";
+  version = "7.5.8";
 
   src = fetchurl {
     urls = [
       "https://waterlander.net/dos2unix/files/dos2unix-${finalAttrs.version}.tar.gz"
       "mirror://sourceforge/project/dos2unix/dos2unix/${finalAttrs.version}/dos2unix-${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-Zp7icSCucVifY4/joWfW6lT4Yz9asbKCVRvXp8lRDfo=";
+    hash = "sha256-L0W+tlDz6Ew7iufyhNJQwnAWbQ4buloCPhzGTh9sQjI=";
   };
 
   nativeBuildInputs = [
