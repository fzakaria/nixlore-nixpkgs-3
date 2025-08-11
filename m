From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] toolbox: add onny as maintainer
Date: Mon, 11 Aug 2025 13:59:23 +0000
Message-ID: <432812.patch.39b0973bb421@nixpkgs.nixlore.dev>
In-Reply-To: <432812@nixpkgs.nixlore.dev>
References: <432812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432812/commits/39b0973bb42125a0ea6ef36981989be4c44525f5
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toolbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/toolbox/package.nix b/pkgs/by-name/to/toolbox/package.nix
index d486990f1ec7..894cf337202a 100644
--- a/pkgs/by-name/to/toolbox/package.nix
+++ b/pkgs/by-name/to/toolbox/package.nix
@@ -76,7 +76,7 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/containers/toolbox/releases/tag/${finalAttrs.version}";
     description = "Tool for containerized command line environments on Linux";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.onny ];
     mainProgram = "toolbox";
   };
 })
