From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] orc: add missing license (bsd3)
Date: Sun, 11 Aug 2013 03:16:27 +0000
Message-ID: <818.patch.8e023d078cb2@nixpkgs.nixlore.dev>
In-Reply-To: <818@nixpkgs.nixlore.dev>
References: <818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/818/commits/8e023d078cb2071edf2f5fd9fa5f9308ad05e5e3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/orc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/orc/default.nix b/pkgs/development/compilers/orc/default.nix
index 25abd8f3e853..fbb25effdec6 100644
--- a/pkgs/development/compilers/orc/default.nix
+++ b/pkgs/development/compilers/orc/default.nix
@@ -11,6 +11,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "The Oil Runtime Compiler";
     homepage = "http://code.entropywave.com/orc/";
+    license = stdenv.lib.license.bsd3;
     platform = stdenv.lib.platforms.linux;
   };
 }
