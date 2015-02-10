From: "Brendan Long" <self@brendanlong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: Update to 0.10.22
Date: Tue, 10 Feb 2015 00:03:05 +0000
Message-ID: <6274.patch.a88b2624596c@nixpkgs.nixlore.dev>
In-Reply-To: <6274@nixpkgs.nixlore.dev>
References: <6274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6274/commits/a88b2624596ce76371e5b54fed16d86cef259c74
X-GitHub-Login: brendanlong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index ef4c1a582300..b31a6528c244 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -4,12 +4,12 @@ with goPackages;
 
 buildGoPackage rec {
   name = "syncthing-${version}";
-  version = "0.10.21";
+  version = "0.10.22";
   goPackagePath = "github.com/syncthing/syncthing";
   src = fetchgit {
     url = "git://github.com/syncthing/syncthing.git";
     rev = "refs/tags/v${version}";
-    sha256 = "60cd8607cf7d2837252680f6c2879aba1f35a2c74a47c2f2ea874d6eed2adaa5";
+    sha256 = "d96eff0dac5d542388d643f4b9e29ade6f7c52a570a00a48e7b5f81882d719dc";
   };
 
   subPackages = [ "cmd/syncthing" ];
