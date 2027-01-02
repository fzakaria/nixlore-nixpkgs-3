From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zigpy: 2.5.2 -> 2.5.3
Date: Sat, 02 Jan 2027 00:10:28 +0000
Message-ID: <610367.patch.5a45b14d9801@nixpkgs.nixlore.dev>
In-Reply-To: <610367@nixpkgs.nixlore.dev>
References: <610367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610367/commits/5a45b14d9801ee53f52b2ed6e0bf22f284245903
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zigpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
index 16d81f4d6155..82b0394f5816 100644
--- a/pkgs/development/python-modules/zigpy/default.nix
+++ b/pkgs/development/python-modules/zigpy/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zigpy";
-  version = "2.5.2";
+  version = "2.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy";
     tag = finalAttrs.version;
-    hash = "sha256-CVxerMprGV81FjiqM8OVCXHao/R7b8fvXqmBGVQCtUU=";
+    hash = "sha256-Uwc824eYV8XVuI5vTULZkodb4pbGp8yn1ABdBPxAXMI=";
   };
 
   postPatch = ''
