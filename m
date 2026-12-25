From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-firmware: 20261124 -> 20261224
Date: Fri, 25 Dec 2026 09:59:42 +0000
Message-ID: <607167.patch.579e47c9de43@nixpkgs.nixlore.dev>
In-Reply-To: <607167@nixpkgs.nixlore.dev>
References: <607167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607167/commits/579e47c9de43fe8d7728ebce4f1eee6571e2d043
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/kernel-firmware/linux-firmware/-/compare/20261124...20261224
(cherry picked from commit 4689f9c4bd6b00b086f27b90c6d172dc90b54d86)
---
 pkgs/by-name/li/linux-firmware/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linux-firmware/package.nix b/pkgs/by-name/li/linux-firmware/package.nix
index 8289218c30cc..26f9d86e363a 100644
--- a/pkgs/by-name/li/linux-firmware/package.nix
+++ b/pkgs/by-name/li/linux-firmware/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "linux-firmware";
-  version = "20261124";
+  version = "20261224";
 
   src = fetchFromGitLab {
     owner = "kernel-firmware";
     repo = "linux-firmware";
     tag = version;
-    hash = "sha256-7iWet8RejUgm9L2oiZkUiWoW7NvtKZ+fBaVDFgGLcnM=";
+    hash = "sha256-9gM0yfAMj8i7BuGeY2GWcy0i/WOvCu6ZMxX2Od1E0v8=";
   };
 
   postUnpack = ''
