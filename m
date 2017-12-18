From: "Nikolay Yakimov" <root@livid.pp.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atom-beta: 1.23.0-beta0->1.24.0-beta1
Date: Mon, 18 Dec 2017 14:40:46 +0000
Message-ID: <32810.patch.ca56287e1500@nixpkgs.nixlore.dev>
In-Reply-To: <32810@nixpkgs.nixlore.dev>
References: <32810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32810/commits/ca56287e1500cdc6eb6df9f19be108c7f959ca2e
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/atom/beta.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/atom/beta.nix b/pkgs/applications/editors/atom/beta.nix
index bc39d3466765..61392b734dd9 100644
--- a/pkgs/applications/editors/atom/beta.nix
+++ b/pkgs/applications/editors/atom/beta.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "atom-beta-${version}";
-  version = "1.23.0-beta0";
+  version = "1.24.0-beta1";
 
   src = fetchurl {
     url = "https://github.com/atom/atom/releases/download/v${version}/atom-amd64.deb";
-    sha256 = "1vfc8jin07kivdmyw88vbzinbjsb6py9n2ggpvy4cccagnvxwj2y";
+    sha256 = "04cyxmk2h8qg9rzs8rm28xsahkkq9d8j14afmp5yx4p26qycdbg5";
     name = "${name}.deb";
   };
 
