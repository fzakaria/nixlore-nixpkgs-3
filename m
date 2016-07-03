From: "Rastus Vernon" <rastus.vernon@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptsetup: update project homepage
Date: Sun, 03 Jul 2016 19:32:51 +0000
Message-ID: <16680.patch.bf16c9ce2de3@nixpkgs.nixlore.dev>
In-Reply-To: <16680@nixpkgs.nixlore.dev>
References: <16680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16680/commits/bf16c9ce2de3ab50ff01b781d0ea67eda2afb828
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project was moved from code.google.com to gitlab.com.
---
 pkgs/os-specific/linux/cryptsetup/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
index 3222ddbd7d9e..8e92aaf63463 100644
--- a/pkgs/os-specific/linux/cryptsetup/default.nix
+++ b/pkgs/os-specific/linux/cryptsetup/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
              ++ stdenv.lib.optional enablePython python;
 
   meta = {
-    homepage = http://code.google.com/p/cryptsetup/;
+    homepage = https://gitlab.com/cryptsetup/cryptsetup/;
     description = "LUKS for dm-crypt";
     license = stdenv.lib.licenses.gpl2;
     maintainers = with stdenv.lib.maintainers; [ viric chaoflow ];
