From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] toolbox: add onny as maintainer
Date: Mon, 11 Aug 2025 13:59:23 +0000
Message-ID: <432812.patch.4642db9fe674@nixpkgs.nixlore.dev>
In-Reply-To: <432812@nixpkgs.nixlore.dev>
References: <432812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432812/commits/4642db9fe674abb970e5718e813b4c5c71cbb720
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Muse Ember 1.1 Free)
---
 pkgs/by-name/to/toolbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/toolbox/package.nix b/pkgs/by-name/to/toolbox/package.nix
index 0960c42b4a37..c1d53ccd0a15 100644
--- a/pkgs/by-name/to/toolbox/package.nix
+++ b/pkgs/by-name/to/toolbox/package.nix
@@ -78,7 +78,7 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/containers/toolbox/releases/tag/${finalAttrs.version}";
     description = "Tool for containerized command line environments on Linux";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.onny ];
     mainProgram = "toolbox";
   };
 })
