From: "Phil Scott" <me@philscotted.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tome4: add new maintainer
Date: Sun, 28 Jun 2015 16:23:21 +0000
Message-ID: <8544.patch.52339c7c7006@nixpkgs.nixlore.dev>
In-Reply-To: <8544@nixpkgs.nixlore.dev>
References: <8544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8544/commits/52339c7c70069269239ab5b3cfa4bb3edbeac3df
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix          | 1 +
 pkgs/games/tome4/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index e5a199e2181d..2aeedbfa9c2b 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -56,6 +56,7 @@
   cdepillabout = "Dennis Gosnell <cdep.illabout@gmail.com>";
   cfouche = "Chaddaï Fouché <chaddai.fouche@gmail.com>";
   chaoflow = "Florian Friesdorf <flo@chaoflow.net>";
+  chattered = "Phil Scott <me@philscotted.com>";
   christopherpoole = "Christopher Mark Poole <mail@christopherpoole.net>";
   coconnor = "Corey O'Connor <coreyoconnor@gmail.com>";
   codyopel = "Cody Opel <codyopel@gmail.com>";
diff --git a/pkgs/games/tome4/default.nix b/pkgs/games/tome4/default.nix
index 8ff82767cb7a..7b7b0808aa99 100644
--- a/pkgs/games/tome4/default.nix
+++ b/pkgs/games/tome4/default.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "http://te4.org/";
     description = "Tales of Maj'eyal (rogue-like game)";
+    maintainers = [ stdenv.lib.maintainers.chattered  ];
     license = stdenv.lib.licenses.gpl3;
   };
 }
