From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nss: 3.28.3 -> 3.29.3
Date: Fri, 31 Mar 2017 15:49:47 +0000
Message-ID: <24508.patch.4d7d5bad4b35@nixpkgs.nixlore.dev>
In-Reply-To: <24508@nixpkgs.nixlore.dev>
References: <24508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24508/commits/4d7d5bad4b3503384e56f02f6fbbae79c19d9ba5
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
index e378c5b8a8aa..4613b6fd3c86 100644
--- a/pkgs/development/libraries/nss/default.nix
+++ b/pkgs/development/libraries/nss/default.nix
@@ -9,11 +9,11 @@ let
 
 in stdenv.mkDerivation rec {
   name = "nss-${version}";
-  version = "3.28.3";
+  version = "3.29.3";
 
   src = fetchurl {
-    url = "mirror://mozilla/security/nss/releases/NSS_3_28_3_RTM/src/${name}.tar.gz";
-    sha256 = "1wrx2ig6yvgywjs25hzy4szgml21hwhd7ds0ghyfybhkiq7lyg6x";
+    url = "mirror://mozilla/security/nss/releases/NSS_3_29_3_RTM/src/${name}.tar.gz";
+    sha256 = "1sz1r2iml9bhd4iqiqz75gii855a25895vpy9scjky0y4lqwrp9m";
   };
 
   buildInputs = [ perl zlib sqlite ];
