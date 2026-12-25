From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutt: 2.4.3 -> 2.5.0
Date: Fri, 25 Dec 2026 21:14:36 +0000
Message-ID: <607399.patch.5468bd0a7806@nixpkgs.nixlore.dev>
In-Reply-To: <607399@nixpkgs.nixlore.dev>
References: <607399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607399/commits/5468bd0a7806feb1e092bb01be232b29233dfd77
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: http://www.mutt.org/relnotes/2.5/
---
 pkgs/by-name/mu/mutt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mutt/package.nix b/pkgs/by-name/mu/mutt/package.nix
index baa084601259..124f8d16a829 100644
--- a/pkgs/by-name/mu/mutt/package.nix
+++ b/pkgs/by-name/mu/mutt/package.nix
@@ -31,7 +31,7 @@ assert gpgmeSupport -> sslSupport;
 
 stdenv.mkDerivation rec {
   pname = "mutt";
-  version = "2.4.3";
+  version = "2.5.0";
   outputs = [
     "out"
     "doc"
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://ftp.mutt.org/pub/mutt/${pname}-${version}.tar.gz";
-    hash = "sha256-zpFU46/t5iLZi5CiLIfQbzIFHJMKmvsrfvQWVsTbyUg=";
+    hash = "sha256-efZXA1eouchTYOYMdynn3ycZFngaTz61OwG2RNxPqgk=";
   };
 
   patches = [
