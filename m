From: "Brendan Miller" <dev.miller.brendan@dev.bwater.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pants13-pre: 1.3.0.dev13 -> 1.3.0.dev19
Date: Mon, 01 May 2017 18:09:35 +0000
Message-ID: <25402.patch.064882e52ab3@nixpkgs.nixlore.dev>
In-Reply-To: <25402@nixpkgs.nixlore.dev>
References: <25402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25402/commits/064882e52ab3e5c96e8c9bd1495228ed84b83a10
X-GitHub-Login: bhmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulling in the latest dev release from pants to get the latest bug fixes
and features.

Implements NixOS/nixpkgs#25401
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c92d2c5117a6..4ab8879d1c8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8645,12 +8645,12 @@ in {
 
   pants13-pre = buildPythonPackage rec {
     pname   = "pantsbuild.pants";
-    version = "1.3.0.dev13";
+    version = "1.3.0.dev19";
     name    = "${pname}-${version}";
 
     src = self.fetchPypi {
       inherit pname version;
-      sha256 = "0gnz0f74s53xccfdn78v2dg1m3gx2mm0pdmmjvs5ikfbb9lidhz4";
+      sha256 = "07gxx8kzkcx3pm2qd5sz2xb3nw9khvbapiqdzgjvzbvai2gsd5qq";
     };
 
     prePatch = ''
