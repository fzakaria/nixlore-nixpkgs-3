From: "Jean-Pierre PRUNARET" <jean-pierre+git@prunetwork.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] usa name attribute
Date: Tue, 28 Mar 2017 21:11:16 +0000
Message-ID: <24421.patch.5614fbd32ae9@nixpkgs.nixlore.dev>
In-Reply-To: <24421@nixpkgs.nixlore.dev>
References: <24421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24421/commits/5614fbd32ae950fdf0b265ebba15e8e8b7228aef
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/rpm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
index 844339f91ce6..7552f330f2df 100644
--- a/pkgs/tools/package-management/rpm/default.nix
+++ b/pkgs/tools/package-management/rpm/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   name = "rpm-4.13.0.1";
 
   src = fetchurl {
-    url = "http://ftp.rpm.org/releases/rpm-4.13.x/rpm-4.13.0.1.tar.bz2";
+    url = "http://ftp.rpm.org/releases/rpm-4.13.x/${name}.tar.bz2";
     sha256 = "03cvbwbfrhm0fa02j7828k1qp05hf2m0fradwcf2nqhrsjkppz17";
   };
 
