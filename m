From: "orbitz" <orbitz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add myself to maintainers, remove 0.9.4, set maintainer for this packge to me
Date: Fri, 08 Mar 2013 21:44:40 +0000
Message-ID: <365.patch.55be059467ce@nixpkgs.nixlore.dev>
In-Reply-To: <365@nixpkgs.nixlore.dev>
References: <365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365/commits/55be059467ce77ae48298d97b48df803093b0c39
X-GitHub-Login: orbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/opam/default.nix | 3 ++-
 pkgs/lib/maintainers.nix                      | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
index 670c37a4e937..714c5aca686b 100644
--- a/pkgs/development/tools/ocaml/opam/default.nix
+++ b/pkgs/development/tools/ocaml/opam/default.nix
@@ -53,7 +53,8 @@ stdenv.mkDerivation rec {
   doCheck = false;
 
   meta = {
+    maintainers = stdenv.lib.maintainers.orbitz;
     description = "A package manager for ocaml";
-    platforms = stdenv.lib.platforms.all;
+    platforms   = stdenv.lib.platforms.all;
   };
 }
diff --git a/pkgs/lib/maintainers.nix b/pkgs/lib/maintainers.nix
index 76aa2de723de..a2e8b50c10ec 100644
--- a/pkgs/lib/maintainers.nix
+++ b/pkgs/lib/maintainers.nix
@@ -27,6 +27,7 @@
   marcweber = "Marc Weber <marco-oweber@gmx.de>";
   mornfall = "Petr Ročkai <me@mornfall.net>";
   neznalek = "Vladimír Čunát <vcunat@gmail.com>";
+  orbitz = "Malcolm Matalka <mmatalka@gmail.com>";
   page = "Carles Pagès <page@cubata.homelinux.net>";
   phreedom = "Evgeny Egorochkin <phreedom.stdin@gmail.com>";
   pierron = "Nicolas B. Pierron <nixos@nbp.name>";
