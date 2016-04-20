From: "Micxjo Funkcio" <micxjo@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] girara: 0.2.5 -> 0.2.6
Date: Wed, 20 Apr 2016 02:25:23 +0000
Message-ID: <14837.patch.c77902bc7afb@nixpkgs.nixlore.dev>
In-Reply-To: <14837@nixpkgs.nixlore.dev>
References: <14837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14837/commits/c77902bc7afb4d54aa4564c6ac11c83aa3f37aef
X-GitHub-Login: micxjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/girara/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/girara/default.nix b/pkgs/applications/misc/girara/default.nix
index cfa38a118614..47e301757958 100644
--- a/pkgs/applications/misc/girara/default.nix
+++ b/pkgs/applications/misc/girara/default.nix
@@ -5,11 +5,11 @@ assert withBuildColors -> ncurses != null;
 with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "girara-${version}";
-  version = "0.2.5";
+  version = "0.2.6";
 
   src = fetchurl {
     url = "http://pwmt.org/projects/girara/download/${name}.tar.gz";
-    sha256 = "14m8mfbck49ldwi1w2i47bbg5c9daglcmvz9v2g1hnrq8k8g5x2w";
+    sha256 = "03wsxj27hvcbs3x96nah7j3paclifwlfag8kdph4kldl48srp9pb";
   };
 
   preConfigure = ''
