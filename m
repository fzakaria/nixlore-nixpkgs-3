From: "luz.paz" <luzpaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcl: 1.8.1 -> 1.9.1
Date: Tue, 02 Apr 2019 17:41:43 +0000
Message-ID: <58825.patch.4cf0a08abfdb@nixpkgs.nixlore.dev>
In-Reply-To: <58825@nixpkgs.nixlore.dev>
References: <58825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58825/commits/4cf0a08abfdbbb5cbb789e35ba42087b33d892d3
X-GitHub-Login: luzpaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PointCloudLibrary/pcl/releases/tag/pcl-1.9.1
---
 pkgs/development/libraries/pcl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pcl/default.nix b/pkgs/development/libraries/pcl/default.nix
index 14eff45e4a17..4d112df7aa01 100644
--- a/pkgs/development/libraries/pcl/default.nix
+++ b/pkgs/development/libraries/pcl/default.nix
@@ -4,13 +4,13 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "pcl-1.8.1";
+  name = "pcl-1.9.1";
 
   src = fetchFromGitHub {
     owner = "PointCloudLibrary";
     repo = "pcl";
     rev = name;
-    sha256 = "05wvqqi2fyk5innw4mg356r71c1hmc9alc7xkf4g81ds3b3867xq";
+    sha256 = "40668357738d682c71929d7bc21a4db39312187855c6456751e2aae9dc6b29de";
   };
 
   patches = [
