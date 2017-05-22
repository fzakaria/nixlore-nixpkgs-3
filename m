From: "Brendan Miller" <bhmiller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pants13-pre: 1.3.0.dev19 -> 1.3.0rc2
Date: Mon, 22 May 2017 16:41:01 +0000
Message-ID: <25995.patch.b737ddd65d14@nixpkgs.nixlore.dev>
In-Reply-To: <25995@nixpkgs.nixlore.dev>
References: <25995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25995/commits/b737ddd65d141768e53c098807a06ba2caee4a16
X-GitHub-Login: bhmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulling in the latest 1.3.0 release candidate from pants.
---
 pkgs/development/tools/build-managers/pants/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/pants/default.nix b/pkgs/development/tools/build-managers/pants/default.nix
index 575012f27e8f..80ac3c60608f 100644
--- a/pkgs/development/tools/build-managers/pants/default.nix
+++ b/pkgs/development/tools/build-managers/pants/default.nix
@@ -61,12 +61,12 @@ in {
 
   pants13-pre = buildPythonApplication rec {
     pname   = "pantsbuild.pants";
-    version = "1.3.0.dev19";
+    version = "1.3.0rc2";
     name    = "${pname}-${version}";
 
     src = fetchPypi {
       inherit pname version;
-      sha256 = "07gxx8kzkcx3pm2qd5sz2xb3nw9khvbapiqdzgjvzbvai2gsd5qq";
+      sha256 = "1d3i0jwhn94b96b3lwwxd10007hnxw6dw1azmwv3hhwq713gwnpi";
     };
 
     prePatch = ''
