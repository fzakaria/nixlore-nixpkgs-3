From: "Brendan Long" <self@brendanlong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: Update to 0.10.21.
Date: Wed, 21 Jan 2015 20:31:35 +0000
Message-ID: <5891.patch.6399e62c1169@nixpkgs.nixlore.dev>
In-Reply-To: <5891@nixpkgs.nixlore.dev>
References: <5891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5891/commits/6399e62c116968e688fc927087c3ff23bb944904
X-GitHub-Login: brendanlong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 5ea5c8900525..e3c8d148ed8d 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "syncthing-${version}";
-  version = "0.10.20";
+  version = "0.10.21";
 
   src = fetchgit {
     url = "git://github.com/syncthing/syncthing.git";
     rev = "refs/tags/v${version}";
-    sha256 = "2d61a5b1ca45e4ad0805413e8965a6f3d61256cccb7a6a08cc146bf7433f5d80";
+    sha256 = "60cd8607cf7d2837252680f6c2879aba1f35a2c74a47c2f2ea874d6eed2adaa5";
   };
 
   buildInputs = [ go ];
