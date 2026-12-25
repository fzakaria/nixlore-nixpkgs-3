From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] ristretto: 0.14.0 -> 0.14.1
Date: Fri, 25 Dec 2026 14:33:01 +0000
Message-ID: <607239.patch.35aba6ed93f7@nixpkgs.nixlore.dev>
In-Reply-To: <607239@nixpkgs.nixlore.dev>
References: <607239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607239/commits/35aba6ed93f746a984c6b4d66b7bd78f5ae9b90a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/ristretto/-/compare/ristretto-0.14.0...ristretto-0.14.1
---
 pkgs/by-name/ri/ristretto/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ristretto/package.nix b/pkgs/by-name/ri/ristretto/package.nix
index 91f4e55af016..17b4e3104f36 100644
--- a/pkgs/by-name/ri/ristretto/package.nix
+++ b/pkgs/by-name/ri/ristretto/package.nix
@@ -13,6 +13,7 @@
   libexif,
   libxfce4ui,
   libxfce4util,
+  libxfce4windowing,
   xfconf,
   gnome,
   libheif,
@@ -24,14 +25,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ristretto";
-  version = "0.14.0";
+  version = "0.14.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "ristretto";
     tag = "ristretto-${finalAttrs.version}";
-    hash = "sha256-3Jlm0fqFKOQF9DG1hqc7P2MrILDe/gKkxkT9WPRflBo=";
+    hash = "sha256-mpFCU3F+56Htcptt1zkF9nHtOFtx/MbmlChX1QwQAe8=";
   };
 
   strictDeps = true;
@@ -52,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libexif
     libxfce4ui
     libxfce4util
+    libxfce4windowing
     xfconf
   ];
 
