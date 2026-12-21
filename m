From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliproxyapi: 8.1.32 -> 8.1.35
Date: Mon, 21 Dec 2026 21:02:27 +0000
Message-ID: <605712.patch.6687deee8089@nixpkgs.nixlore.dev>
In-Reply-To: <605712@nixpkgs.nixlore.dev>
References: <605712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605712/commits/6687deee8089c69ecc0b38b7f51d2d069d5b518e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit fd30a6807ffd73207e93d3836114ad7e40ba56fa)
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index f1b38c21325e..95c2230a68f2 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,13 +11,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.1.32";
+  version = "8.1.35";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KCVSZbHo7H6nFN/9H/Zmtxz3MkNwEvABeA3QoDubkz8=";
+    hash = "sha256-yAcyHeyDuM83NSsmlXqdjuTFWOUmJho4x2+qmPbluGE=";
   };
 
   vendorHash = "sha256-0Z+YLc70yYGHhsEqqLoHCsZe5n9lIFLiRQ+yzejqDfg=";
