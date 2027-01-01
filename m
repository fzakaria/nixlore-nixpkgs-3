From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microbin: 2.1.4 -> 2.2.0
Date: Fri, 01 Jan 2027 13:19:33 +0000
Message-ID: <610145.patch.f0d9474fc123@nixpkgs.nixlore.dev>
In-Reply-To: <610145@nixpkgs.nixlore.dev>
References: <610145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610145/commits/f0d9474fc123353a9d4594daa38cd4ea7c0970ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf46e960a3d351da9580411952baba85b2a2bbd1)
---
 pkgs/by-name/mi/microbin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/microbin/package.nix b/pkgs/by-name/mi/microbin/package.nix
index 2e494f2f915c..6f3b48e25125 100644
--- a/pkgs/by-name/mi/microbin/package.nix
+++ b/pkgs/by-name/mi/microbin/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "microbin";
-  version = "2.1.4";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "szabodanika";
     repo = "microbin";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ipSMiUJgbZ0kijGs7Ok8bRTGdFzygIPEY6ZuJ/eRb9s=";
+    hash = "sha256-tfCSMDXncYtFrexC9nMkFV4/NOL3OoeAD5h8IzjeCAU=";
   };
 
-  cargoHash = "sha256-vvSQfXu67RNBXzfDIE2rcfUOcAfTACaVRvSBBITJ9gY=";
+  cargoHash = "sha256-0Lcl88KrxVJhwA5pfDIL3jkJcJJCvPK1jkM+bXHl/fg=";
 
   nativeBuildInputs = [ pkg-config ];
 
