From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbig2enc: 0.32 -> 0.33
Date: Mon, 28 Dec 2026 23:27:18 +0000
Message-ID: <608722.patch.7f7afc672c04@nixpkgs.nixlore.dev>
In-Reply-To: <608722@nixpkgs.nixlore.dev>
References: <608722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608722/commits/7f7afc672c04b752c9f8f6f8fa763f0d83a56daf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jb/jbig2enc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jb/jbig2enc/package.nix b/pkgs/by-name/jb/jbig2enc/package.nix
index 4cec9b8424bd..db5c78ceb20e 100644
--- a/pkgs/by-name/jb/jbig2enc/package.nix
+++ b/pkgs/by-name/jb/jbig2enc/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jbig2enc";
-  version = "0.32";
+  version = "0.33";
 
   src = fetchFromGitHub {
     owner = "agl";
     repo = "jbig2enc";
     rev = finalAttrs.version;
-    hash = "sha256-tOyj5axPfsvlk33URUw90j6lJcG14No+ryAaa0B6Ni8=";
+    hash = "sha256-Mi1qZs1kSB8lOtL/dE+gKczjWA4HaGGEFPk/0idl2uY=";
   };
 
   nativeBuildInputs = [
