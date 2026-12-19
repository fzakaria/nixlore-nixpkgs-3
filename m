From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filius: 2.14.0 -> 2.15.0
Date: Sat, 19 Dec 2026 19:07:02 +0000
Message-ID: <604759.patch.fc669167b17c@nixpkgs.nixlore.dev>
In-Reply-To: <604759@nixpkgs.nixlore.dev>
References: <604759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604759/commits/fc669167b17cf258c01081a40740bd53eff4142e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filius/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
index 806935be79bb..adb6ce940ca1 100644
--- a/pkgs/by-name/fi/filius/package.nix
+++ b/pkgs/by-name/fi/filius/package.nix
@@ -10,13 +10,13 @@
 
 maven.buildMavenPackage rec {
   pname = "filius";
-  version = "2.14.0";
+  version = "2.15.0";
 
   src = fetchFromGitLab {
     owner = "filius1";
     repo = "filius";
     tag = "v${version}";
-    hash = "sha256-LXedyREtdinbxwg4CiC2ei7w5v/bZp8H6vwwHQ3GTwg=";
+    hash = "sha256-tXSDzhGweKNQv4Qazzreb+hMQV84uVdhHFSQ2W+rOWA=";
   };
 
   mvnHash = "sha256-PDBVNU07kCyulPZ3EFUS+RvnLxT/YpNara7RRm4npRM=";
