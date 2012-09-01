From: "Dmitry Malikov" <color404051h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Tig: cosmetics
Date: Sat, 01 Sep 2012 23:54:30 +0000
Message-ID: <119.patch.8ffc870e7819@nixpkgs.nixlore.dev>
In-Reply-To: <119@nixpkgs.nixlore.dev>
References: <119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119/commits/8ffc870e78198acbb4f8dd36c4cbcf527fe4bb0d
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20d64ff11e4f..88cfccf24a38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6980,7 +6980,6 @@ let
   git = gitAndTools.git;
   gitFull = gitAndTools.gitFull;
   gitSVN = gitAndTools.gitSVN;
-  tig = gitAndTools.tig;
 
   giv = callPackage ../applications/graphics/giv {
     pcre = pcre.override { unicodeSupport = true; };
@@ -7719,6 +7718,8 @@ let
     inherit (gnome) libIDL;
   };
 
+  tig = gitAndTools.tig;
+
   timidity = callPackage ../tools/misc/timidity { };
 
   tkcvs = callPackage ../applications/version-management/tkcvs { };
