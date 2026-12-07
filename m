From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adminer: 6.3.1 -> 6.3.3
Date: Mon, 07 Dec 2026 21:55:10 +0000
Message-ID: <598968.patch.a843f80a376d@nixpkgs.nixlore.dev>
In-Reply-To: <598968@nixpkgs.nixlore.dev>
References: <598968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598968/commits/a843f80a376da28a441929b70a2c0ab9e18cd62b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adminer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
index ce20bc1b8221..a0aa872096c7 100644
--- a/pkgs/by-name/ad/adminer/package.nix
+++ b/pkgs/by-name/ad/adminer/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "adminer";
-  version = "6.3.1";
+  version = "6.3.3";
 
   # not using fetchFromGitHub as the git repo relies on submodules that are included in the tar file
   src = fetchurl {
     url = "https://github.com/vrana/adminer/releases/download/v${finalAttrs.version}/adminer-${finalAttrs.version}.zip";
-    hash = "sha256-QR/oifyH5JOmyZrs0O0OWkgr1yt87GFLQLZqBlz2OWo=";
+    hash = "sha256-RBwc1OMcHw/PWjMnjm3D1zgdlvPlKeMqXHLniQb/NcA=";
   };
 
   nativeBuildInputs = [
