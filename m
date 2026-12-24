From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xreader: 4.8.0 -> 4.8.1
Date: Thu, 24 Dec 2026 15:37:10 +0000
Message-ID: <606957.patch.1fe17a61b6f4@nixpkgs.nixlore.dev>
In-Reply-To: <606957@nixpkgs.nixlore.dev>
References: <606957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606957/commits/1fe17a61b6f44b86d7c9ae7a119453813b604a4f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/xreader/compare/4.8.0...4.8.1

(cherry picked from commit 68fe300b6bcdcd4665cc86d7b2d2ba628ecac6c5)
---
 pkgs/by-name/xr/xreader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xreader/package.nix b/pkgs/by-name/xr/xreader/package.nix
index e9b3e352717c..942ddd594f2f 100644
--- a/pkgs/by-name/xr/xreader/package.nix
+++ b/pkgs/by-name/xr/xreader/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xreader";
-  version = "4.8.0";
+  version = "4.8.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xreader";
     rev = finalAttrs.version;
-    hash = "sha256-YJKls/6aiNR/uAG4RtDLI7N9b6nap+8a+f6zXuGZ1FE=";
+    hash = "sha256-BxPWo1JmRZDD1qjnFIdyx6u8NY7WGCcXRMfaNwk5uGk=";
   };
 
   nativeBuildInputs = [
