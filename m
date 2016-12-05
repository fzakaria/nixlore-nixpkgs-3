From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] awslogs: 0.5 -> 0.7
Date: Mon, 05 Dec 2016 12:43:05 +0000
Message-ID: <20921.patch.2164c941f773@nixpkgs.nixlore.dev>
In-Reply-To: <20921@nixpkgs.nixlore.dev>
References: <20921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20921/commits/2164c941f773621bf54f90141e3e5fd562708e51
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a8e25f8fcb0..5f21f7a63d42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1544,10 +1544,10 @@ in {
 
   awslogs = buildPythonPackage rec {
     name = "awslogs-${version}";
-    version = "0.5";
+    version = "0.7";
     src = pkgs.fetchurl {
-      url = "https://github.com/jorgebastida/awslogs/archive/0.5.tar.gz";
-      sha256 = "1hhvxsr8ishz645wv3r6px1652qqlaxrpxhcgf82q29h6w3ydsmk";
+      url = "https://github.com/jorgebastida/awslogs/archive/0.7.tar.gz";
+      sha256 = "0ywx6nb5p8x55fbmziqd79w1cnb3bidwrpyjfybbw755arl8yjv1";
     };
 
     doCheck = false;
