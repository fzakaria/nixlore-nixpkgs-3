From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jflex: use new source url
Date: Sun, 18 Nov 2018 21:22:20 +0000
Message-ID: <50631.patch.33326bee7f58@nixpkgs.nixlore.dev>
In-Reply-To: <50631@nixpkgs.nixlore.dev>
References: <50631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50631/commits/33326bee7f58c6f0e1411bf101bbfed7cf13008d
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/java/jflex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/java/jflex/default.nix b/pkgs/development/libraries/java/jflex/default.nix
index 6947536fafb7..bc7b2f1d3630 100644
--- a/pkgs/development/libraries/java/jflex/default.nix
+++ b/pkgs/development/libraries/java/jflex/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   name = "jflex-1.6.1";
 
   src = fetchurl {
-    url = "http://jflex.de/${name}.tar.gz";
+    url = "http://jflex.de/release/${name}.tar.gz";
     sha256 = "1h7q2vhb4s42g4pqz5xxxliagprray7i9krr6hyaz1mjlx7gnycq";
   };
 
