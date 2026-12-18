From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imgw-pib: 2.5.3 -> 3.0.0
Date: Fri, 18 Dec 2026 12:34:38 +0000
Message-ID: <604192.patch.7be44adb0660@nixpkgs.nixlore.dev>
In-Reply-To: <604192@nixpkgs.nixlore.dev>
References: <604192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604192/commits/7be44adb0660429e8fa9b54d0076cebf822aba16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218123438.itCpwXQOpa_mStzoALrE_L0PQkLzN2NXxF5a_dZXKo0@z>

---
 pkgs/development/python-modules/imgw-pib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imgw-pib/default.nix b/pkgs/development/python-modules/imgw-pib/default.nix
index d7992970f5f8..03a1d159db7b 100644
--- a/pkgs/development/python-modules/imgw-pib/default.nix
+++ b/pkgs/development/python-modules/imgw-pib/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "imgw-pib";
-  version = "2.5.3";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bieniu";
     repo = "imgw-pib";
     tag = finalAttrs.version;
-    hash = "sha256-gA3SGINITBcVf0oBOB90JXpeAGCs3FkH+56CCryO1NE=";
+    hash = "sha256-VNKiMFShmrYiSkGGX7pvJGlD6VYGX2J1o7j8MD1iQGg=";
   };
 
   build-system = [ setuptools ];
