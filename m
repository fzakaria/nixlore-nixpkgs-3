From: "Emiel (Andrath) Kollof" <324236+ekollof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xepher: 1.1.1 -> 1.2.0
Date: Thu, 29 Oct 2026 15:12:01 +0000
Message-ID: <580553.patch.9489675564f8@nixpkgs.nixlore.dev>
In-Reply-To: <580553@nixpkgs.nixlore.dev>
References: <580553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580553/commits/9489675564f84480642e9081a7e3852ba0919f3e
X-GitHub-Login: ekollof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029151201.i0Zm-wCiClmdYGuht0I8_4WP1pjl1180P8fQT4szWws@z>

Assisted-by: Muse Ember 1.1 Free (OpenCode)
---
 pkgs/by-name/xe/xepher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xepher/package.nix b/pkgs/by-name/xe/xepher/package.nix
index dd98ff4770e3..b3d79dcdcd98 100644
--- a/pkgs/by-name/xe/xepher/package.nix
+++ b/pkgs/by-name/xe/xepher/package.nix
@@ -26,7 +26,7 @@
 # develops and releases this plugin with Clang.
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "xepher";
-  version = "1.1.1";
+  version = "1.2.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -35,7 +35,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     owner = "ekollof";
     repo = "xepher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WoiinRYab/ClVe3mfPQWdtiYcGi/DuJjRmI6aVUIYbo=";
+    hash = "sha256-tOxZ7CYGOTxVF+ej+cdfIYsy1KUxoOHbq9LbDEzNllA=";
   };
 
   # The makefile configures CMake itself and writes xmpp.so in the source
