From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python314Packages.nix-kernel: fix version date
Date: Thu, 21 May 2026 14:28:53 +0000
Message-ID: <522675.patch.ce971ed3a049@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/ce971ed3a0499928777ca68da004a56cc15e5cbb
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GTrunSec/nix-kernel/commit/dfa42d0812d508ded99f690ee1a83281d900a3ec was made at 2020-05-27
---
 pkgs/development/python-modules/nix-kernel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nix-kernel/default.nix b/pkgs/development/python-modules/nix-kernel/default.nix
index 360a2c65024c..7408055c12fc 100644
--- a/pkgs/development/python-modules/nix-kernel/default.nix
+++ b/pkgs/development/python-modules/nix-kernel/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage {
   pname = "nix-kernel";
-  version = "unstable-2020-04-26";
+  version = "unstable-2020-05-27";
   pyproject = true;
 
   disabled = !isPy3k;
