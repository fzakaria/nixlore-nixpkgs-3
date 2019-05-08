From: "dawidsowa" <dawid_sowa@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gallery-dl: 1.8.2 -> 1.8.3
Date: Wed, 08 May 2019 10:38:59 +0000
Message-ID: <61136.patch.4bf92ed8161f@nixpkgs.nixlore.dev>
In-Reply-To: <61136@nixpkgs.nixlore.dev>
References: <61136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61136/commits/4bf92ed8161f4a8eb00bebdbfb88a5ba2822213f
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gallery-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gallery-dl/default.nix b/pkgs/applications/misc/gallery-dl/default.nix
index 48290bfbd2f8..4b2bcde04a47 100644
--- a/pkgs/applications/misc/gallery-dl/default.nix
+++ b/pkgs/applications/misc/gallery-dl/default.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gallery_dl";
-  version = "1.8.2";
+  version = "1.8.3";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "6c5995b7d24dfaae7bdf71b9261e5044b01adbd5d5302aaff9ac4a30bbceedb6";
+    sha256 = "671ee6ff7baa3d63393d9856686313b4e0146f875dd937326942dd2fff605a72";
   };
 
   doCheck = false;
