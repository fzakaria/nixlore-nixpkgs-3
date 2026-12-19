From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spsdk: 3.14.1 -> 3.15.0
Date: Sat, 19 Dec 2026 22:00:15 +0000
Message-ID: <604819.patch.ce8b414ea5ee@nixpkgs.nixlore.dev>
In-Reply-To: <604819@nixpkgs.nixlore.dev>
References: <604819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604819/commits/ce8b414ea5ee456e9754d56aaff70e17a5afdaaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spsdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
index 5bb39a6b01eb..7077d1b1deea 100644
--- a/pkgs/development/python-modules/spsdk/default.nix
+++ b/pkgs/development/python-modules/spsdk/default.nix
@@ -53,14 +53,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spsdk";
-  version = "3.14.1";
+  version = "3.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nxp-mcuxpresso";
     repo = "spsdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-remX0pbEDngLILPszXuknHMmBDSKALbY5cbU+DBTcLY=";
+    hash = "sha256-/9t2JaPnMhCfPLyA5N/N8ccSMFj+RY/CJZ7AXMvcFZU=";
   };
 
   postPatch = ''
