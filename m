From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cc-switch-cli: add yiyu as maintainer
Date: Mon, 07 Dec 2026 18:46:16 +0000
Message-ID: <598884.patch.054e0d6e4f1b@nixpkgs.nixlore.dev>
In-Reply-To: <598884@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884/commits/054e0d6e4f1b9c6506011b27359aa9f4e160bfe6
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cc-switch-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
index 82854b722470..8d24c3b7df6d 100644
--- a/pkgs/by-name/cc/cc-switch-cli/package.nix
+++ b/pkgs/by-name/cc/cc-switch-cli/package.nix
@@ -121,7 +121,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/SaladDay/cc-switch-cli";
     changelog = "https://github.com/SaladDay/cc-switch-cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bryango ];
+    maintainers = with lib.maintainers; [
+      bryango
+      yiyu
+    ];
     mainProgram = "cc-switch";
     platforms = lib.platforms.unix;
   };
