From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] firebird: 2.5.2.26540-0 -> 2.5.6.27020-0
Date: Fri, 07 Oct 2016 10:09:31 +0000
Message-ID: <19321.patch.7cd52ef8cba6@nixpkgs.nixlore.dev>
In-Reply-To: <19321@nixpkgs.nixlore.dev>
References: <19321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19321/commits/7cd52ef8cba6b8b4aad72676be7c6a3498ce58ed
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ecec0414748be6a04bfc0c9e5e9e4be806e58ce4)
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
