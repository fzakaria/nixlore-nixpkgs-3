From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dumbpipe: add kamadorueda to maintainers
Date: Mon, 28 Dec 2026 20:04:01 +0000
Message-ID: <608640.patch.a5dea9142eb6@nixpkgs.nixlore.dev>
In-Reply-To: <608640@nixpkgs.nixlore.dev>
References: <608640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608640/commits/a5dea9142eb68071b4b1547bd110bd306cacb0f3
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model: Claude Sonnet 5.6)
---
 pkgs/by-name/du/dumbpipe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/dumbpipe/package.nix b/pkgs/by-name/du/dumbpipe/package.nix
index 2e70c6f9db80..5cb58f2b0864 100644
--- a/pkgs/by-name/du/dumbpipe/package.nix
+++ b/pkgs/by-name/du/dumbpipe/package.nix
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
       mit
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "dumbpipe";
   };
 })
