From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fairywren: 0-unstable-2026-11-27 -> 0-unstable-2026-12-15
Date: Sat, 19 Dec 2026 05:30:44 +0000
Message-ID: <604525.patch.eb491bc3cf4a@nixpkgs.nixlore.dev>
In-Reply-To: <604525@nixpkgs.nixlore.dev>
References: <604525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604525/commits/eb491bc3cf4aac47474d93c2d2a54222975beff3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fairywren/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fairywren/package.nix b/pkgs/by-name/fa/fairywren/package.nix
index 2562a7e9ef32..4a4f49e690a7 100644
--- a/pkgs/by-name/fa/fairywren/package.nix
+++ b/pkgs/by-name/fa/fairywren/package.nix
@@ -25,13 +25,13 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants
     strictDeps = true;
 
     inherit pname;
-    version = "0-unstable-2026-11-27";
+    version = "0-unstable-2026-12-15";
 
     src = fetchFromGitLab {
       owner = "FreshDoctor";
       repo = "FairyWren-Icons";
-      rev = "dcdf32598224cb10d9c895a06c12b040feca1247";
-      hash = "sha256-/aRXiqFUAQ9ABuSvMyBjQqiKr6CTRwTCJy1rpl7qlAc=";
+      rev = "1c235353206bd6c1a55917e782a74bfeb66ed322";
+      hash = "sha256-9to4T7WlgP/1rcM5Bt7Pg2LCLRe0+WbgYOO1sFRjhVs=";
     };
 
     propagatedBuildInputs = [
