From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazygit: 0.68.0 -> 0.69.0
Date: Fri, 25 Dec 2026 15:48:49 +0000
Message-ID: <607266.patch.845b49d4d6dc@nixpkgs.nixlore.dev>
In-Reply-To: <607266@nixpkgs.nixlore.dev>
References: <607266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607266/commits/845b49d4d6dcc7da6a59b4bd0c0112d49343e718
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jesseduffield/lazygit/releases/tag/v0.69.0
Diff: https://github.com/jesseduffield/lazygit/compare/v0.68.0...v0.69.0
---
 pkgs/by-name/la/lazygit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index 6056170b9116..752c8aa2d8d5 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lazygit";
-  version = "0.68.0";
+  version = "0.69.0";
 
   src = fetchFromGitHub {
     owner = "jesseduffield";
     repo = "lazygit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zp2mBasYqWmWA1K5ttacmX2RXrocihNNT71REM7xDkk=";
+    hash = "sha256-/Q3rI0vrPCjG4s8tEGkwrOjGQ/816LqpPdVGRKhTEV8=";
   };
 
   vendorHash = null;
