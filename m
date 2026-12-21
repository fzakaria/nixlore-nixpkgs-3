From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dms: 1.9.0 -> 1.9.1
Date: Mon, 21 Dec 2026 02:32:26 +0000
Message-ID: <605320.patch.8ec7c8d03779@nixpkgs.nixlore.dev>
In-Reply-To: <605320@nixpkgs.nixlore.dev>
References: <605320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605320/commits/8ec7c8d037794f41a23597a85006a424c0a74c6f
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 59c0e04f1b34bfa46f60d6a0b9cdca68105e55c8)
---
 pkgs/by-name/dm/dms/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dm/dms/package.nix b/pkgs/by-name/dm/dms/package.nix
index fa1099653336..9e88ae116014 100644
--- a/pkgs/by-name/dm/dms/package.nix
+++ b/pkgs/by-name/dm/dms/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dms";
-  version = "1.9.0";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "anacrolix";
     repo = "dms";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n7H83WL9Z3FB7hG+vncGyB2YL6Vp6n4C6PImnLLvuY0=";
+    hash = "sha256-0VYpy1iFdUOPMCiSnpA/HWRy0kH30DG+dNWD/Lwi2b8=";
   };
 
   vendorHash = "sha256-4UqPdHDej9KWhwaAsxr5989X6DkNimXbnhLvqgRgKhI=";
