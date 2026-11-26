From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httplib: 0.66.0 -> 0.71.0
Date: Thu, 26 Nov 2026 08:41:10 +0000
Message-ID: <593496.patch.fd46c2a9f183@nixpkgs.nixlore.dev>
In-Reply-To: <593496@nixpkgs.nixlore.dev>
References: <593496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593496/commits/fd46c2a9f183e597179b74c4d76737a795c5aba7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httplib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/httplib/package.nix b/pkgs/by-name/ht/httplib/package.nix
index 1b64d3b06a12..00df7e9be3ef 100644
--- a/pkgs/by-name/ht/httplib/package.nix
+++ b/pkgs/by-name/ht/httplib/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "httplib";
-  version = "0.66.0";
+  version = "0.71.0";
 
   src = fetchFromGitHub {
     owner = "yhirose";
     repo = "cpp-httplib";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-bEO91gji14uiRmCGbxiUy0fv4WVxqhSR0Ql1rAp83ro=";
+    hash = "sha256-fsd5sdFg/aMQjGHByMAemOQZ1M/5qNvKsteln0ybxfM=";
   };
 
   nativeBuildInputs = [
