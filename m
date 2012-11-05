From: "Paolo Capriotti" <p.capriotti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update git-annex to 3.20121017
Date: Mon, 05 Nov 2012 14:00:16 +0000
Message-ID: <181.patch.6ac427d3915f@nixpkgs.nixlore.dev>
In-Reply-To: <181@nixpkgs.nixlore.dev>
References: <181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181/commits/6ac427d3915f88c3ddc08f9958bd69c739651df6
X-GitHub-Login: pcapriotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git-annex/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-annex/default.nix b/pkgs/applications/version-management/git-and-tools/git-annex/default.nix
index 13b3d263ad40..79473242e89e 100644
--- a/pkgs/applications/version-management/git-and-tools/git-annex/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-annex/default.nix
@@ -11,14 +11,14 @@
 }:
 
 let
-  version = "3.20121010";
+  version = "3.20121017";
 in
 stdenv.mkDerivation {
   name = "git-annex-${version}";
 
   src = fetchurl {
     url = "http://git.kitenet.net/?p=git-annex.git;a=snapshot;sf=tgz;h=refs/tags/${version}";
-    sha256 = "4db543af6cbcb2d92c808c01969425d1fd1a916b37386dcdfe1a3101876ccde2";
+    sha256 = "1949efb22cd3154323ee00d3ab62b07158df4024283a67a53134a1fa2efa9841";
     name = "git-annex-${version}.tar.gz";
   };
 
