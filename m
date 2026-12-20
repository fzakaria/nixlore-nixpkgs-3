From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] xed-editor: 3.9.4 -> 3.9.5
Date: Sun, 20 Dec 2026 04:09:14 +0000
Message-ID: <604931.patch.de8fe39e7157@nixpkgs.nixlore.dev>
In-Reply-To: <604931@nixpkgs.nixlore.dev>
References: <604931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604931/commits/de8fe39e71573281ee1187b2d176a2371389dce5
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/xed/compare/3.9.4...3.9.5
---
 pkgs/by-name/xe/xed-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xed-editor/package.nix b/pkgs/by-name/xe/xed-editor/package.nix
index 576cf6684a4c..291ae95f853b 100644
--- a/pkgs/by-name/xe/xed-editor/package.nix
+++ b/pkgs/by-name/xe/xed-editor/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xed-editor";
-  version = "3.9.4";
+  version = "3.9.5";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xed";
     rev = finalAttrs.version;
-    hash = "sha256-1rWMIrh+Ui/cqGTFhjU7TAhThNlqUY2wmaLxX7Oj4+Y=";
+    hash = "sha256-X1IfG8xXVRyigcp4cCcBjvHBOdjhBqn7X9PxuYxqnM4=";
   };
 
   patches = [
