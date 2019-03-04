From: =?utf-8?q?G=C3=BCrkan_G=C3=BCr?= <gurkan.gur@innogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitAndTools.gita: 0.7.2 -> 0.8.2
Date: Mon, 04 Mar 2019 15:32:24 +0000
Message-ID: <56828.patch.0f87efb60ca5@nixpkgs.nixlore.dev>
In-Reply-To: <56828@nixpkgs.nixlore.dev>
References: <56828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56828/commits/0f87efb60ca5a284c24446ba8398f4abdebe8860
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/gita/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/gita/default.nix b/pkgs/applications/version-management/git-and-tools/gita/default.nix
index 6979a47cdfc1..899f33218a10 100644
--- a/pkgs/applications/version-management/git-and-tools/gita/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/gita/default.nix
@@ -1,12 +1,12 @@
 { lib, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
-  version = "0.7.3";
+  version = "0.8.2";
   pname = "gita";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "0ccqjf288513im7cvafiw4ypbp9s3z0avyzd4jzr13m38jrsss3r";
+    sha256 = "16jpnl323x86dkrnh4acyvi9jknhgi3r0ccv63rkjcmd0srkaxkk";
   };
 
   propagatedBuildInputs = with python3Packages; [
