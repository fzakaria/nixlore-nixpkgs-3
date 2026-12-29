From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canfigger: 0.3.2 -> 0.3.3
Date: Tue, 29 Dec 2026 00:32:28 +0000
Message-ID: <608746.patch.0fd7dca12b29@nixpkgs.nixlore.dev>
In-Reply-To: <608746@nixpkgs.nixlore.dev>
References: <608746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608746/commits/0fd7dca12b2996b17f0d198cd08280d0e687fe98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canfigger/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/canfigger/package.nix b/pkgs/by-name/ca/canfigger/package.nix
index 331c0783a90a..751d88ce0deb 100644
--- a/pkgs/by-name/ca/canfigger/package.nix
+++ b/pkgs/by-name/ca/canfigger/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "canfigger";
-  version = "0.3.2";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "andy5995";
     repo = "canfigger";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vqNfakpouoQGKFCyNsn4Cney0UXVYBMCJhwEhaIGPrI=";
+    hash = "sha256-xiZlbRUBugrOds0+LvTeVBx86zylorBB7LT8SPyS1Wg=";
   };
 
   nativeBuildInputs = [
