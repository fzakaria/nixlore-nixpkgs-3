From: "devhell" <^@regexmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: 0.11.13 -> 0.11.15
Date: Tue, 14 Jul 2015 22:02:06 +0000
Message-ID: <8822.patch.451c3db11314@nixpkgs.nixlore.dev>
In-Reply-To: <8822@nixpkgs.nixlore.dev>
References: <8822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8822/commits/451c3db113148c7df383adb5966236aca30d7d3a
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/syncthing/syncthing/releases
---
 pkgs/applications/networking/syncthing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 1a3430b128fb..d3b419349915 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -4,12 +4,12 @@ with goPackages;
 
 buildGoPackage rec {
   name = "syncthing-${version}";
-  version = "0.11.13";
+  version = "0.11.15";
   goPackagePath = "github.com/syncthing/syncthing";
   src = fetchgit {
     url = "git://github.com/syncthing/syncthing.git";
     rev = "refs/tags/v${version}";
-    sha256 = "07045f4c24e546f4e8307acedeb5fe72b023db57bbf4d73b56d7fe2c75d694dc";
+    sha256 = "15cnzgc9csxdqliidsbcm0nh200w88q96n31yf2x5my7k44hmzca";
   };
 
   subPackages = [ "cmd/syncthing" ];
