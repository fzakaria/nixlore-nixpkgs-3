From: "Emiel (Andrath) Kollof" <324236+ekollof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xepher: 1.2.0 -> 1.3.0
Date: Thu, 29 Oct 2026 15:12:02 +0000
Message-ID: <580553.patch.23300b7f6d45@nixpkgs.nixlore.dev>
In-Reply-To: <580553@nixpkgs.nixlore.dev>
References: <580553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580553/commits/23300b7f6d458e7608c273ef025dd3ee66b1fe21
X-GitHub-Login: ekollof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029151202.v1BE1YoNhJiHG-v9IjfRTEU-bRIu9YtT1zRfpWoIYEM@z>

Assisted-by: Muse Ember 1.1 Free (OpenCode)
---
 pkgs/by-name/xe/xepher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xepher/package.nix b/pkgs/by-name/xe/xepher/package.nix
index b3d79dcdcd98..f8a6aedcf943 100644
--- a/pkgs/by-name/xe/xepher/package.nix
+++ b/pkgs/by-name/xe/xepher/package.nix
@@ -26,7 +26,7 @@
 # develops and releases this plugin with Clang.
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "xepher";
-  version = "1.2.0";
+  version = "1.3.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -35,7 +35,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     owner = "ekollof";
     repo = "xepher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tOxZ7CYGOTxVF+ej+cdfIYsy1KUxoOHbq9LbDEzNllA=";
+    hash = "sha256-yDAV0i2Z0ucBH79Q+c9OtccnjDivCFbzKo7OwEFF13s=";
   };
 
   # The makefile configures CMake itself and writes xmpp.so in the source
