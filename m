From: "Kaz Wesley" <kaz@lambdaverse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] squashme
Date: Mon, 09 Apr 2018 19:27:24 +0000
Message-ID: <38659.patch.c9f3e2755381@nixpkgs.nixlore.dev>
In-Reply-To: <38659@nixpkgs.nixlore.dev>
References: <38659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38659/commits/c9f3e27553813563af04d3c0b599c48311381013
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 5 +++++
 pkgs/development/tools/iaca/2.1.nix | 1 +
 pkgs/development/tools/iaca/3.0.nix | 1 +
 3 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ca2ecd8708c2..3953856b2f1d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1897,6 +1897,11 @@
     email = "info+nix@chmist.com";
     name = "karolchmist";
   };
+  kazcw = {
+    email = "kaz@lambdaverse.org";
+    github = "kazcw";
+    name = "Kaz Wesley";
+  };
   kentjames = {
     email = "jameschristopherkent@gmail.com";
     github = "kentjames";
diff --git a/pkgs/development/tools/iaca/2.1.nix b/pkgs/development/tools/iaca/2.1.nix
index 793a6990028e..c434fd5a7dec 100644
--- a/pkgs/development/tools/iaca/2.1.nix
+++ b/pkgs/development/tools/iaca/2.1.nix
@@ -29,5 +29,6 @@ stdenv.mkDerivation {
     homepage = https://software.intel.com/en-us/articles/intel-architecture-code-analyzer/;
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ kazcw ];
   };
 }
diff --git a/pkgs/development/tools/iaca/3.0.nix b/pkgs/development/tools/iaca/3.0.nix
index 19dd5c30ba47..025dfc56721d 100644
--- a/pkgs/development/tools/iaca/3.0.nix
+++ b/pkgs/development/tools/iaca/3.0.nix
@@ -20,5 +20,6 @@ stdenv.mkDerivation {
     homepage = https://software.intel.com/en-us/articles/intel-architecture-code-analyzer/;
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ kazcw ];
   };
 }
