From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.edge-tts: 7.4.2 -> 7.4.3
Date: Sat, 02 Jan 2027 12:37:12 +0000
Message-ID: <610531.patch.479494491c7a@nixpkgs.nixlore.dev>
In-Reply-To: <610531@nixpkgs.nixlore.dev>
References: <610531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610531/commits/479494491c7a9df927e844536b8b20cf4f342d3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/edge-tts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/edge-tts/default.nix b/pkgs/development/python-modules/edge-tts/default.nix
index 4c2eaa989466..127a2c6cd2ce 100644
--- a/pkgs/development/python-modules/edge-tts/default.nix
+++ b/pkgs/development/python-modules/edge-tts/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "edge-tts";
-  version = "7.4.2";
+  version = "7.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rany2";
     repo = "edge-tts";
     tag = version;
-    hash = "sha256-YHxArxdYUXijR5PTrv/KofOzBs4hQ0mw82xjlT5UJd8=";
+    hash = "sha256-sBJVveu1PLkvBJNUjxS2CYUQpRfLIDklNRKsbetViHM=";
   };
 
   build-system = [
