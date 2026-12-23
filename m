From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbt-with-scala-native: 2.1.2 -> 2.1.4
Date: Wed, 23 Dec 2026 07:19:15 +0000
Message-ID: <606301.patch.1ffc8f8c5f8f@nixpkgs.nixlore.dev>
In-Reply-To: <606301@nixpkgs.nixlore.dev>
References: <606301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606301/commits/1ffc8f8c5f8f6d94d623e7bfde3a07bf7828a1c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index 809d4950b88e..5f99d4dd6e2c 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sbt";
-  version = "2.1.2";
+  version = "2.1.4";
 
   src = fetchurl {
     url = "https://github.com/sbt/sbt/releases/download/v${finalAttrs.version}/sbt-${finalAttrs.version}.tgz";
-    hash = "sha256-5uZH0EyDCFBwgJk7D0G+1+ailko/w0gv7rUlFJMKjGQ=";
+    hash = "sha256-G3Z/yxYn0F6x7eBPIoexgroFPRfxtPdo4UyMwOLYVAU=";
   };
 
   # This is baked into conf/sbtopts below, so it is the JDK every sbt
