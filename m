From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xviewer: 3.4.20 -> 3.4.21
Date: Tue, 15 Dec 2026 02:11:05 +0000
Message-ID: <602606.patch.e3a9829e8b2b@nixpkgs.nixlore.dev>
In-Reply-To: <602606@nixpkgs.nixlore.dev>
References: <602606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602606/commits/e3a9829e8b2bcdd077b8bb99ec5900a9e102e26b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xviewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xv/xviewer/package.nix b/pkgs/by-name/xv/xviewer/package.nix
index 1634261597ea..eed399b1786e 100644
--- a/pkgs/by-name/xv/xviewer/package.nix
+++ b/pkgs/by-name/xv/xviewer/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xviewer";
-  version = "3.4.20";
+  version = "3.4.21";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xviewer";
     rev = finalAttrs.version;
-    hash = "sha256-UrRMKfgegHKSjTrpiNLuAsP0X/s60bIm9qUGPE7IQ6Q=";
+    hash = "sha256-khMXbFr79EH4oo+gH+Y+R1FDYBvhGzG3dnuRVTmx2a0=";
   };
 
   nativeBuildInputs = [
