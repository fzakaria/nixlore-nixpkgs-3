From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atril: 1.28.7 -> 1.28.8
Date: Thu, 24 Dec 2026 15:44:26 +0000
Message-ID: <606958.patch.638072f5a132@nixpkgs.nixlore.dev>
In-Reply-To: <606958@nixpkgs.nixlore.dev>
References: <606958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606958/commits/638072f5a1327895f6b25ee7bc9699beac80e3f5
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/atril/compare/v1.28.7...v1.28.8

(cherry picked from commit 8b9e29597869b3b74e870d92ed0425f1ca68f6b2)
---
 pkgs/by-name/at/atril/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atril/package.nix b/pkgs/by-name/at/atril/package.nix
index 8bf75da3b900..47db83440bd9 100644
--- a/pkgs/by-name/at/atril/package.nix
+++ b/pkgs/by-name/at/atril/package.nix
@@ -34,14 +34,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atril";
-  version = "1.28.7";
+  version = "1.28.8";
 
   src = fetchFromGitHub {
     owner = "mate-desktop";
     repo = "atril";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-fzmB3OKxbR1Wv7jVEGkDjqVxxDiKPEjyBVu9+RwW3v8=";
+    hash = "sha256-NvKiYL7kSNDNCp4SW+2eQjrOObvOCYRG6WuElgZplqQ=";
   };
 
   nativeBuildInputs = [
