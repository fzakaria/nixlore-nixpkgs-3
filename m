From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egl-x11: 1.0.6 -> 1.0.7
Date: Thu, 17 Dec 2026 14:37:20 +0000
Message-ID: <603795.patch.56e8d14163f9@nixpkgs.nixlore.dev>
In-Reply-To: <603795@nixpkgs.nixlore.dev>
References: <603795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603795/commits/56e8d14163f9c1aeaa0dc86b7156d464747d2982
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/egl-x11/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eg/egl-x11/package.nix b/pkgs/by-name/eg/egl-x11/package.nix
index bf281fd3a01e..8482a6d467ce 100644
--- a/pkgs/by-name/eg/egl-x11/package.nix
+++ b/pkgs/by-name/eg/egl-x11/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "egl-x11";
-  version = "1.0.6";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "egl-x11";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7IJXGLLz0hE8iHiA3Dll8Q1WJzoJn7ObFX5D/ELoo6g=";
+    hash = "sha256-DDx0c1NzGq/ntSpcDZRkAyJfCJA8j9m29fOxiHV/4XI=";
   };
 
   depsBuildBuild = [
