From: "Christian Theune" <ctheune@thirteen-2.theune>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bump syncthing version to 0.10.30
Date: Mon, 30 Mar 2015 20:00:00 +0000
Message-ID: <7089.patch.703e43949d07@nixpkgs.nixlore.dev>
In-Reply-To: <7089@nixpkgs.nixlore.dev>
References: <7089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7089/commits/703e43949d07258e9ef84992a6d3c4d92f457d50
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index cb8d168c7db1..a96fc5063d8b 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -4,12 +4,12 @@ with goPackages;
 
 buildGoPackage rec {
   name = "syncthing-${version}";
-  version = "0.10.29";
+  version = "0.10.30";
   goPackagePath = "github.com/syncthing/syncthing";
   src = fetchgit {
     url = "git://github.com/syncthing/syncthing.git";
     rev = "refs/tags/v${version}";
-    sha256 = "0zpjcl4gr0r8c0qygvks58ly1k7gp2ngd4dn2d85ci4dddvmmxvj";
+    sha256 = "bd554d42586c85e0a5e766b6a6e87ccc6047f30e189753a1e68e44fd54ca506a";
   };
 
   subPackages = [ "cmd/syncthing" ];
