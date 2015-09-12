From: "Bryan Gardiner" <bog@khumba.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goatee, goatee-gtk: add myself as maintainer
Date: Sat, 12 Sep 2015 03:46:31 +0000
Message-ID: <9811.patch.7d7484747182@nixpkgs.nixlore.dev>
In-Reply-To: <9811@nixpkgs.nixlore.dev>
References: <9811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9811/commits/7d7484747182613505355bea4cac75f30f7aad8d
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                            | 1 +
 .../development/haskell-modules/configuration-hackage2nix.yaml | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 0a146e517258..d2e64463e554 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -141,6 +141,7 @@
   jwilberding = "Jordan Wilberding <jwilberding@afiniate.com>";
   jzellner = "Jeff Zellner <jeffz@eml.cc>";
   kamilchm = "Kamil Chmielewski <kamil.chm@gmail.com>";
+  khumba = "Bryan Gardiner <bog@khumba.net>";
   kkallio = "Karn Kallio <tierpluspluslists@gmail.com>";
   koral = "Koral <koral@mailoo.org>";
   kovirobi = "Kovacsics Robert <kovirobi@gmail.com>";
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index ee41684bfb7a..ecabc4c2b821 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -86,6 +86,9 @@ package-maintainers:
     - cased
     - pipes-csv
     - pipes-mongodb
+  khumba:
+    - goatee
+    - goatee-gtk
   psibi:
     - path-pieces
     - persistent
