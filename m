From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] xfce4-terminal: 1.2.0 -> 1.2.1
Date: Fri, 25 Dec 2026 14:33:07 +0000
Message-ID: <607239.patch.a01a9e1ec5ec@nixpkgs.nixlore.dev>
In-Reply-To: <607239@nixpkgs.nixlore.dev>
References: <607239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607239/commits/a01a9e1ec5ecc7bb3a92941c04767c0162f75a80
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-terminal/-/compare/xfce4-terminal-1.2.0...xfce4-terminal-1.2.1
---
 pkgs/by-name/xf/xfce4-terminal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-terminal/package.nix b/pkgs/by-name/xf/xfce4-terminal/package.nix
index f1421f678a75..9ce244ef0055 100644
--- a/pkgs/by-name/xf/xfce4-terminal/package.nix
+++ b/pkgs/by-name/xf/xfce4-terminal/package.nix
@@ -24,14 +24,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-terminal";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "xfce4-terminal";
     tag = "xfce4-terminal-${finalAttrs.version}";
-    hash = "sha256-2zlx9pt9srMT6iKy89oKKdvh7YALOkyQTy7hRH60AOw=";
+    hash = "sha256-4v5mZ4fMKtYpdTzYvPW4ZGhwWKvzwNOQ6iEkZhkq2zM=";
   };
 
   strictDeps = true;
