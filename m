From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swappy: 1.8.0 -> 1.9.0
Date: Mon, 28 Dec 2026 12:01:18 +0000
Message-ID: <608440.patch.983630ed437c@nixpkgs.nixlore.dev>
In-Reply-To: <608440@nixpkgs.nixlore.dev>
References: <608440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608440/commits/983630ed437cb21d0bff8e61b57a805159e1adf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swappy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swappy/package.nix b/pkgs/by-name/sw/swappy/package.nix
index 88cdbdbae1bb..9dc30103e6de 100644
--- a/pkgs/by-name/sw/swappy/package.nix
+++ b/pkgs/by-name/sw/swappy/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swappy";
-  version = "1.8.0";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "jtheoof";
     repo = "swappy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rPe567ajk/umfZ2HHm+pRxpbMOTyUmqd+22kwDSFMTc=";
+    hash = "sha256-rGei6bI8WLJzpQoNtsJpucrdCERW+BnDON8+UMuekkY=";
   };
 
   nativeBuildInputs = [
