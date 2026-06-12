From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deark: 1.7.2 -> 1.7.4
Date: Fri, 12 Jun 2026 00:37:13 +0000
Message-ID: <530897.patch.1751f58ff7a2@nixpkgs.nixlore.dev>
In-Reply-To: <530897@nixpkgs.nixlore.dev>
References: <530897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530897/commits/1751f58ff7a21b170d935fbcec4e1312ad7c2877
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deark/package.nix b/pkgs/by-name/de/deark/package.nix
index dd7a93ebb059..188da43ef320 100644
--- a/pkgs/by-name/de/deark/package.nix
+++ b/pkgs/by-name/de/deark/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "deark";
-  version = "1.7.2";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
     owner = "jsummers";
     repo = "deark";
     tag = "v${version}";
-    hash = "sha256-FA0O/yJoFByOPEb1UcRWARr2z7CdjWHKa4s8Q4Sl5Zo=";
+    hash = "sha256-f3infH1/pSNC8StAoRBC9JfuK2mSgV+H2ogrAPLOoU0=";
   };
 
   nativeBuildInputs = [
