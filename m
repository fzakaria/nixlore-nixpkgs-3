From: "Lonny Wong" <lonnywong@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trzsz-ssh: 0.1.29 -> 0.1.30
Date: Sun, 27 Dec 2026 18:51:38 +0000
Message-ID: <608169.patch.0a30fd724063@nixpkgs.nixlore.dev>
In-Reply-To: <608169@nixpkgs.nixlore.dev>
References: <608169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608169/commits/0a30fd7240638e5316c5e991aac584dd1de25a1d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b29c9f9ef55a88eeb7e986cdf4793ccd74f84a2)
---
 pkgs/by-name/tr/trzsz-ssh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trzsz-ssh/package.nix b/pkgs/by-name/tr/trzsz-ssh/package.nix
index 1ee41c5b5a35..3d8c8d888746 100644
--- a/pkgs/by-name/tr/trzsz-ssh/package.nix
+++ b/pkgs/by-name/tr/trzsz-ssh/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "trzsz-ssh";
-  version = "0.1.29";
+  version = "0.1.30";
 
   src = fetchFromGitHub {
     owner = "trzsz";
     repo = "trzsz-ssh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/C3YAb9ui824ICWpNyEotcK0T79EBdtwF7+nheyAO/E=";
+    hash = "sha256-tipZEcypvdF7iLeb9ZVmz4mk0N1FlrFFwrncwq6QrVM=";
   };
 
-  vendorHash = "sha256-6Lklyt3A9KEMgxcCgpZEplO0XxrtEFvCzye71EfIeGc=";
+  vendorHash = "sha256-mWtrVy6noTnN3dQax5Ix+TXHGrBcRoLAE1Vnbh75O9c=";
 
   ldflags = [
     "-s"
