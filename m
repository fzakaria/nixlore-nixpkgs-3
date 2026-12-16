From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfabric: 2.7.0 -> 2.8.0
Date: Wed, 16 Dec 2026 05:11:20 +0000
Message-ID: <603062.patch.1f0b26e9ddfa@nixpkgs.nixlore.dev>
In-Reply-To: <603062@nixpkgs.nixlore.dev>
References: <603062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603062/commits/1f0b26e9ddfa1e618fb652fa034552638ae8034e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfabric/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfabric/package.nix b/pkgs/by-name/li/libfabric/package.nix
index 27711ab4f69e..738fddf17988 100644
--- a/pkgs/by-name/li/libfabric/package.nix
+++ b/pkgs/by-name/li/libfabric/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfabric";
-  version = "2.7.0";
+  version = "2.8.0";
 
   enableParallelBuilding = true;
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ofiwg";
     repo = "libfabric";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YDqCgRW+ZJSyf6+9aZebVEA5SAQHMwxofwuYkfGhT4M=";
+    hash = "sha256-+o0dR3edLv73DZmYeuYdfgmMslhvXw4MQsao4vzEKPE=";
   };
 
   outputs = [
