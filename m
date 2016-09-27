From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firebird: 2.5.2.26540-0 -> 2.5.6.27020-0
Date: Tue, 27 Sep 2016 02:27:46 +0000
Message-ID: <18996.patch.ecec0414748b@nixpkgs.nixlore.dev>
In-Reply-To: <18996@nixpkgs.nixlore.dev>
References: <18996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18996/commits/ecec0414748be6a04bfc0c9e5e9e4be806e58ce4
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/firebird/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
index 3e258ee6d3f1..18d8bf5cd195 100644
--- a/pkgs/servers/firebird/default.nix
+++ b/pkgs/servers/firebird/default.nix
@@ -1,5 +1,5 @@
 {stdenv, fetchurl, libedit, ncurses, automake, autoconf, libtool
-, 
+,
   # icu = null: use icu which comes with firebird
 
   # icu = pkgs.icu => you may have trouble sharing database files with windows
@@ -38,7 +38,7 @@
 */
 
 stdenv.mkDerivation rec {
-  version = "2.5.2.26540-0";
+  version = "2.5.6.27020-0";
   name = "firebird-${version}";
 
   # enableParallelBuilding = false; build fails
