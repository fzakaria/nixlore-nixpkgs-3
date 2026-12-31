From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sogo: 5.12.14 -> 5.12.15
Date: Thu, 31 Dec 2026 07:04:01 +0000
Message-ID: <609728.patch.7804b9ffdd05@nixpkgs.nixlore.dev>
In-Reply-To: <609728@nixpkgs.nixlore.dev>
References: <609728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609728/commits/7804b9ffdd052efa6e56a2228fbb29c828833ef5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3545672e9d505080eb3648f13dba862b163601a5)
---
 pkgs/by-name/so/sogo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sogo/package.nix b/pkgs/by-name/so/sogo/package.nix
index ed3a01a644ee..1ff38ba29c89 100644
--- a/pkgs/by-name/so/sogo/package.nix
+++ b/pkgs/by-name/so/sogo/package.nix
@@ -25,14 +25,14 @@
 
 clangStdenv.mkDerivation rec {
   pname = "sogo";
-  version = "5.12.14";
+  version = "5.12.15";
 
   # always update the sope package as well, when updating sogo
   src = fetchFromGitHub {
     owner = "Alinto";
     repo = "sogo";
     rev = "SOGo-${version}";
-    hash = "sha256-ArYaQRkFqUwDqyfrLXHYuk/Xakti4sKFcC7DSawNxBc=";
+    hash = "sha256-RTzZJRPN8G8pJj0VSjXX038efw6iazXt2XzPemi9L3c=";
   };
 
   nativeBuildInputs = [
