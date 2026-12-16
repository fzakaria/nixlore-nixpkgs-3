From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vhs: 2.0.0 -> 2.0.1
Date: Wed, 16 Dec 2026 12:56:49 +0000
Message-ID: <603191.patch.2c1a919b894f@nixpkgs.nixlore.dev>
In-Reply-To: <603191@nixpkgs.nixlore.dev>
References: <603191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603191/commits/2c1a919b894f85b28d042e94352322dab3fd389e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vh/vhs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vh/vhs/package.nix b/pkgs/by-name/vh/vhs/package.nix
index a41310eae93a..e8e29ed909df 100644
--- a/pkgs/by-name/vh/vhs/package.nix
+++ b/pkgs/by-name/vh/vhs/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "vhs";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "vhs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FWep70PjlYVqNIOEU2wrw6/Qgmi0xOCAs2rbY1gaY5Q=";
+    hash = "sha256-dhI6QrID99p6kF36yeG2dcM3MRxm2+m84vAOJdstSB0=";
   };
 
-  vendorHash = "sha256-Sq5R+z4DyMiyIzb6+7IEq2F5DIvmVSJj2NpqIgQeHhE=";
+  vendorHash = "sha256-Itk2d38NGfhsmO3sw+dNeVOSrPY4FfBa2JJk57KnrnQ=";
 
   nativeBuildInputs = [
     installShellFiles
