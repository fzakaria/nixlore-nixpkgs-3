From: "Tom Dimiduk" <tom@dimiduk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add missing which dependency to xonsh
Date: Fri, 13 May 2016 11:28:58 +0000
Message-ID: <15432.patch.fcfea27c2ce2@nixpkgs.nixlore.dev>
In-Reply-To: <15432@nixpkgs.nixlore.dev>
References: <15432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15432/commits/fcfea27c2ce2611d60f53776b68684a26218c8be
X-GitHub-Login: tdimiduk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/xonsh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
index 5af78c27266f..b198c3aa2bf3 100644
--- a/pkgs/shells/xonsh/default.nix
+++ b/pkgs/shells/xonsh/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, python3Packages}:
+{stdenv, fetchurl, python3Packages, which}:
 
 python3Packages.buildPythonApplication rec {
   name = "xonsh-${version}";
