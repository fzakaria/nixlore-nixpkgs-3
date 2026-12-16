From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eudev: 3.3.1 -> 3.3.2
Date: Wed, 16 Dec 2026 17:15:42 +0000
Message-ID: <603284.patch.cc93e66cef4e@nixpkgs.nixlore.dev>
In-Reply-To: <603284@nixpkgs.nixlore.dev>
References: <603284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603284/commits/cc93e66cef4e61df5bcb3e1ff25efbd39fafe3d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eudev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eu/eudev/package.nix b/pkgs/by-name/eu/eudev/package.nix
index 9dc5de710458..f0ca9694f517 100644
--- a/pkgs/by-name/eu/eudev/package.nix
+++ b/pkgs/by-name/eu/eudev/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eudev";
-  version = "3.3.1";
+  version = "3.3.2";
 
   src = fetchFromGitHub {
     owner = "eudev-project";
     repo = "eudev";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vPj81hm62iXI2t4+yZRTiot5zIzwX6UWd/09WOlS4I8=";
+    hash = "sha256-iLPkEhz/whbOdWQXNAear9ye9CDRIVbPsNidGx0XCbI=";
   };
 
   nativeBuildInputs = [
