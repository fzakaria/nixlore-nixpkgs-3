From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] xfce4-taskmanager: 1.6.0 -> 1.6.1
Date: Fri, 25 Dec 2026 14:33:05 +0000
Message-ID: <607239.patch.a5559218bccf@nixpkgs.nixlore.dev>
In-Reply-To: <607239@nixpkgs.nixlore.dev>
References: <607239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607239/commits/a5559218bccf0956da45ea9c6017e959aa1bbf61
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-taskmanager/-/compare/xfce4-taskmanager-1.6.0...xfce4-taskmanager-1.6.1
---
 pkgs/by-name/xf/xfce4-taskmanager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-taskmanager/package.nix b/pkgs/by-name/xf/xfce4-taskmanager/package.nix
index 01eccbfb52b8..a9c9ecdf6c77 100644
--- a/pkgs/by-name/xf/xfce4-taskmanager/package.nix
+++ b/pkgs/by-name/xf/xfce4-taskmanager/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-taskmanager";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "xfce4-taskmanager";
     tag = "xfce4-taskmanager-${finalAttrs.version}";
-    hash = "sha256-HQsZ7SmOX8Z5yuQUe+AvQFx+HVWNRRHEO7dE5DnfT/8=";
+    hash = "sha256-baOmeFQebVBHxFxvYWc+nWyz7epvLWA/H9EGyLMjw4k=";
   };
 
   strictDeps = true;
