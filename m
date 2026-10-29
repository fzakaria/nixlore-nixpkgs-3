From: "Emiel (Andrath) Kollof" <324236+ekollof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xepher: 1.3.0 -> 1.3.1
Date: Thu, 29 Oct 2026 15:12:03 +0000
Message-ID: <580553.patch.ace88d00f7f5@nixpkgs.nixlore.dev>
In-Reply-To: <580553@nixpkgs.nixlore.dev>
References: <580553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580553/commits/ace88d00f7f5e94a000ea6642b9217ed10d2cbd6
X-GitHub-Login: ekollof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Muse Ember (OpenCode)
---
 pkgs/by-name/xe/xepher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xepher/package.nix b/pkgs/by-name/xe/xepher/package.nix
index f8a6aedcf943..6881737ea29e 100644
--- a/pkgs/by-name/xe/xepher/package.nix
+++ b/pkgs/by-name/xe/xepher/package.nix
@@ -26,7 +26,7 @@
 # develops and releases this plugin with Clang.
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "xepher";
-  version = "1.3.0";
+  version = "1.3.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -35,7 +35,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     owner = "ekollof";
     repo = "xepher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yDAV0i2Z0ucBH79Q+c9OtccnjDivCFbzKo7OwEFF13s=";
+    hash = "sha256-3Jk1JKQIjw2exdJiA+lBfUqlyCbDW+9bfJA03SvNmso=";
   };
 
   # The makefile configures CMake itself and writes xmpp.so in the source
