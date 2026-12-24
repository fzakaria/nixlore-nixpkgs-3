From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.frida: 17.26.2 -> 17.32.3
Date: Thu, 24 Dec 2026 12:44:09 +0000
Message-ID: <606892.patch.417beb6be4e3@nixpkgs.nixlore.dev>
In-Reply-To: <606892@nixpkgs.nixlore.dev>
References: <606892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606892/commits/417beb6be4e35957d4d1763e8d20299b309bb1da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/frida/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/frida/default.nix b/pkgs/development/python-modules/frida/default.nix
index 241cdf068d35..d92859cb3e81 100644
--- a/pkgs/development/python-modules/frida/default.nix
+++ b/pkgs/development/python-modules/frida/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
 }:
 let
-  version = "17.26.2";
+  version = "17.32.3";
   format = "wheel";
   inherit (stdenvNoCC.hostPlatform) system;
 
@@ -13,15 +13,15 @@ let
   pypiMeta =
     {
       x86_64-linux = {
-        hash = "sha256-gb+F0GV+77muXvkyp2GORgU0prr8G94Kaqd9f1dS61o=";
+        hash = "sha256-Z8k3UJ/Pli0rLVcR9VKv0er1/eUragxIZRQwhTkjzWQ=";
         platform = "manylinux1_x86_64";
       };
       aarch64-linux = {
-        hash = "sha256-9sUaarEDj1S8N8APql+26X67p8xDhNelyUnpRvwwcTI=";
+        hash = "sha256-/r41vaoWW0GbzlbZ1htCBXLXdjySmHqrNLpJRYn8KAE=";
         platform = "manylinux2014_aarch64";
       };
       aarch64-darwin = {
-        hash = "sha256-59sYvYjtkqrkJcnZZAANybTbn1IfJ9mkuWpueIzUVXY=";
+        hash = "sha256-Amxj8qbiQqHEPHxJVH81F1sHjd8yhOtzxlgRhmUP+PE=";
         platform = "macosx_11_0_arm64";
       };
     }
