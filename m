From: "jakka" <jakka@jakka.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add jakka
Date: Sun, 20 Dec 2026 12:16:19 +0000
Message-ID: <605047.patch.293a0fb45352@nixpkgs.nixlore.dev>
In-Reply-To: <605047@nixpkgs.nixlore.dev>
References: <605047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605047/commits/293a0fb453522040c1c8ee399ac1ea2c2c5034a4
X-GitHub-Login: justjakka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 6 ++++++
 pkgs/by-name/gd/gdsdecomp/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c833439fbe4b..8ceb97168eb5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13237,6 +13237,12 @@
     githubId = 5283991;
     name = "Jake Waksbaum";
   };
+  jakka = {
+    email = "jakka@jakka.fyi";
+    github = "justjakka";
+    githubId = 12088444;
+    keys = [ { fingerprint = "D984 697A 7A07 CAAC 6FC5  8C9F 0035 5A27 77EA DE18"; } ];
+  };
   jakubgs = {
     email = "jakub@gsokolowski.pl";
     github = "jakubgs";
diff --git a/pkgs/by-name/gd/gdsdecomp/package.nix b/pkgs/by-name/gd/gdsdecomp/package.nix
index 33ca01782698..cb41c81bbd3b 100644
--- a/pkgs/by-name/gd/gdsdecomp/package.nix
+++ b/pkgs/by-name/gd/gdsdecomp/package.nix
@@ -436,6 +436,7 @@ let
         "aarch64-linux"
         "aarch64-darwin"
       ];
+      maintainers = with lib.maintainers [ jakka ];
       mainProgram = "gdsdecomp";
     };
 
