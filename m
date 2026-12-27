From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debcraft: 1.0.0 -> 1.0.1
Date: Sun, 27 Dec 2026 00:47:44 +0000
Message-ID: <607835.patch.337171acb00a@nixpkgs.nixlore.dev>
In-Reply-To: <607835@nixpkgs.nixlore.dev>
References: <607835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607835/commits/337171acb00af7432264d7014f0534c4ecde63f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debcraft/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/debcraft/package.nix b/pkgs/by-name/de/debcraft/package.nix
index 70be790cbd13..eb80dece772c 100644
--- a/pkgs/by-name/de/debcraft/package.nix
+++ b/pkgs/by-name/de/debcraft/package.nix
@@ -6,14 +6,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "debcraft";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "debcraft";
     tag = "debian/${finalAttrs.version}";
-    hash = "sha256-msb7kxyLsskGLq9bQbeye+KpVdCGfARz2kDyrf43t6A=";
+    hash = "sha256-yYuyTGoIh8V4adik+Mc+YSp3cAZEGaDLqwNXeQ1M/c4=";
   };
 
   strictDeps = true;
