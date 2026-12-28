From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hackernews-tui: change meta.mainProgram
Date: Mon, 28 Dec 2026 11:20:09 +0000
Message-ID: <608422.patch.f7a80ed7fec3@nixpkgs.nixlore.dev>
In-Reply-To: <608422@nixpkgs.nixlore.dev>
References: <608422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608422/commits/f7a80ed7fec39d0d709d3df7191e013f3826fe88
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/608421
---
 pkgs/by-name/ha/hackernews-tui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hackernews-tui/package.nix b/pkgs/by-name/ha/hackernews-tui/package.nix
index 2ea3d0a12463..016dd6a234cb 100644
--- a/pkgs/by-name/ha/hackernews-tui/package.nix
+++ b/pkgs/by-name/ha/hackernews-tui/package.nix
@@ -24,6 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/aome510/hackernews-TUI/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ paepcke ];
-    mainProgram = "hackernews-tui";
+    mainProgram = "hackernews_tui";
   };
 })
