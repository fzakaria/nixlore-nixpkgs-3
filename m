From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-xapp: 3.0.6 -> 3.0.7
Date: Wed, 23 Dec 2026 10:02:49 +0000
Message-ID: <606339.patch.0857a94bb2a8@nixpkgs.nixlore.dev>
In-Reply-To: <606339@nixpkgs.nixlore.dev>
References: <606339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606339/commits/0857a94bb2a896f2689a12ba4d9238609b404779
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-xapp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-xapp/default.nix b/pkgs/development/python-modules/python-xapp/default.nix
index a453a90ac08e..327b7d4f276b 100644
--- a/pkgs/development/python-modules/python-xapp/default.nix
+++ b/pkgs/development/python-modules/python-xapp/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "python-xapp";
-  version = "3.0.6";
+  version = "3.0.7";
 
   pyproject = false;
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "linuxmint";
     repo = "python3-xapp";
     rev = version;
-    hash = "sha256-+JnoNUSZqmB7IsswNxEWlFSLXNtmIQKUd0RT/ylOsmI=";
+    hash = "sha256-s3B1oVkyqeIFloxyiFpc01rHqhRpcBXdQdy0Qi4Qshw=";
   };
 
   nativeBuildInputs = [
