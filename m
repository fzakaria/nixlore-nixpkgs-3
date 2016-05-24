From: "Andrey Trachenko" <goodrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] simavr: add maintainer
Date: Tue, 24 May 2016 21:37:56 +0000
Message-ID: <15681.patch.d7ae272835ba@nixpkgs.nixlore.dev>
In-Reply-To: <15681@nixpkgs.nixlore.dev>
References: <15681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15681/commits/d7ae272835ba733686d0ba1230dcc2cece994ebb
X-GitHub-Login: goodrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                       | 1 +
 pkgs/development/tools/simavr/default.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 544caabf8e44..ca417f199952 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -149,6 +149,7 @@
   gleber = "Gleb Peregud <gleber.p@gmail.com>";
   globin = "Robin Gloster <mail@glob.in>";
   goibhniu = "Cillian de Róiste <cillian.deroiste@gmail.com>";
+  goodrone = "Andrew Trachenko <goodrone@gmail.com>";
   Gonzih = "Max Gonzih <gonzih@gmail.com>";
   gpyh = "Yacine Hmito <yacine.hmito@gmail.com>";
   gridaphobe = "Eric Seidel <eric@seidel.io>";
diff --git a/pkgs/development/tools/simavr/default.nix b/pkgs/development/tools/simavr/default.nix
index fb0c668801db..8eaeb8036258 100644
--- a/pkgs/development/tools/simavr/default.nix
+++ b/pkgs/development/tools/simavr/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     description = "A lean and mean Atmel AVR simulator for Linux";
     homepage    = https://github.com/buserror/simavr;
     license     = licenses.gpl3;
-    maintainers = with maintainers; [ offline ];
+    maintainers = with maintainers; [ goodrone ];
   };
 
 }
