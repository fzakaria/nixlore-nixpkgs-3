From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg-docs: 1.7.3 -> 1.7.4
Date: Tue, 29 Dec 2026 02:57:52 +0000
Message-ID: <608786.patch.588085d98ab1@nixpkgs.nixlore.dev>
In-Reply-To: <608786@nixpkgs.nixlore.dev>
References: <608786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608786/commits/588085d98ab10f8be93e584cc33e76b76f21200b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xorg-docs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xorg-docs/package.nix b/pkgs/by-name/xo/xorg-docs/package.nix
index 2d81c08103a5..d6830e62d17f 100644
--- a/pkgs/by-name/xo/xorg-docs/package.nix
+++ b/pkgs/by-name/xo/xorg-docs/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xorg-docs";
-  version = "1.7.3";
+  version = "1.7.4";
 
   src = fetchurl {
     url = "mirror://xorg/individual/doc/xorg-docs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-KKLy7rXZ/1i4WWH/Pte6qvH/oTLiqB+LK7l8tJm83e8=";
+    hash = "sha256-werEw+JrCnhK8tn+L+UrT4OT9QAC9tGQvEwybH6JfoE=";
   };
 
   strictDeps = true;
