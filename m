From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update syncthing 0.6.2 -> 0.6.3
Date: Sun, 22 Mar 2015 16:20:38 +0000
Message-ID: <6935.patch.a94891c31519@nixpkgs.nixlore.dev>
In-Reply-To: <6935@nixpkgs.nixlore.dev>
References: <6935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6935/commits/a94891c31519a1c0d65181f51b51992a1d3384af
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2956c2d4110a..34e18b87cdb6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10916,13 +10916,13 @@ let
   };
 
   syncthing-gtk = buildPythonPackage rec {
-    version = "0.6.2";
+    version = "0.6.3";
     name = "syncthing-gtk-${version}";
     src = pkgs.fetchFromGitHub {
       owner = "syncthing";
       repo = "syncthing-gtk";
       rev = "v${version}";
-      sha256 = "0dfs5kzdj9ld20i23w6ldj7z761rwnnbqkr0l12wkgcxi58jcqds";
+      sha256 = "1qa5bw2qizjiqvkms8i31wsjf8cw9p0ciamxgfgq6n37wcalv6ms";
     };
 
     disabled = isPy3k;
