From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onednn: 3.13 -> 3.15
Date: Thu, 20 Aug 2026 07:47:41 +0000
Message-ID: <554624.patch.baca72362a6c@nixpkgs.nixlore.dev>
In-Reply-To: <554624@nixpkgs.nixlore.dev>
References: <554624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554624/commits/baca72362a6c8221e440e0c5d6e1950a64c6a3b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onednn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onednn/package.nix b/pkgs/by-name/on/onednn/package.nix
index 27dacac41a07..ad1854781183 100644
--- a/pkgs/by-name/on/onednn/package.nix
+++ b/pkgs/by-name/on/onednn/package.nix
@@ -11,13 +11,13 @@
 # https://github.com/oneapi-src/oneDNN#oneapi-deep-neural-network-library-onednn
 stdenv.mkDerivation (finalAttrs: {
   pname = "onednn";
-  version = "3.13";
+  version = "3.15";
 
   src = fetchFromGitHub {
     owner = "uxlfoundation";
     repo = "oneDNN";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wgYcZT04nL6ALG0sNkA4fjfkYag/l4CQY4P6S5TrJZo=";
+    hash = "sha256-zn42JR8v0rzmFSKxcVMPkzeUj88GJNMfPRru0XHEL8U=";
   };
 
   outputs = [
