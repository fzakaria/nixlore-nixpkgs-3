From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] atril: 1.28.7 -> 1.28.8
Date: Mon, 21 Dec 2026 23:12:51 +0000
Message-ID: <605757.patch.8b9e29597869@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/8b9e29597869b3b74e870d92ed0425f1ca68f6b2
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/atril/compare/v1.28.7...v1.28.8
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
