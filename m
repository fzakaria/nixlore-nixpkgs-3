From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sox_ng: 14.9.0.1 -> 14.9.0.2
Date: Sun, 27 Dec 2026 13:56:50 +0000
Message-ID: <608061.patch.c978d2f74b0d@nixpkgs.nixlore.dev>
In-Reply-To: <608061@nixpkgs.nixlore.dev>
References: <608061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608061/commits/c978d2f74b0dcd49587436795892015435ff80e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sox_ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sox_ng/package.nix b/pkgs/by-name/so/sox_ng/package.nix
index 47727c288b74..49777fac2a8e 100644
--- a/pkgs/by-name/so/sox_ng/package.nix
+++ b/pkgs/by-name/so/sox_ng/package.nix
@@ -49,13 +49,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sox";
-  version = "14.9.0.1";
+  version = "14.9.0.2";
 
   src = fetchFromCodeberg {
     owner = "sox_ng";
     repo = "sox_ng";
     tag = "sox_ng-${finalAttrs.version}";
-    hash = "sha256-E7OkpCMz8O8tTwXYhWG978qpeyPcr9oom/MZqGZDbFM=";
+    hash = "sha256-CtGjP+pu5+XtfwI6RO5Aq24zTy2z1poW+BMcrz5Mjbo=";
   };
 
   strictDeps = true;
