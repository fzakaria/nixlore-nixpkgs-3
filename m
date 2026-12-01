From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arkade: 0.12.0 -> 0.12.3
Date: Tue, 01 Dec 2026 00:17:36 +0000
Message-ID: <595874.patch.55e0912c10bc@nixpkgs.nixlore.dev>
In-Reply-To: <595874@nixpkgs.nixlore.dev>
References: <595874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595874/commits/55e0912c10bc7703c232648559befece0f8b89aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arkade/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arkade/package.nix b/pkgs/by-name/ar/arkade/package.nix
index ea2dc512c404..e1cb32684b0d 100644
--- a/pkgs/by-name/ar/arkade/package.nix
+++ b/pkgs/by-name/ar/arkade/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "arkade";
-  version = "0.12.0";
+  version = "0.12.3";
 
   src = fetchFromGitHub {
     owner = "alexellis";
     repo = "arkade";
     tag = finalAttrs.version;
-    hash = "sha256-AZ5KHtPgtsWrP0SSjAANfIoj1LYklEEAgsT80FfNkyM=";
+    hash = "sha256-QTbf8Yj0hG0XS7gZnLgMXpAsVzKtaMLrAbmzFbRgBm4=";
   };
 
   env.CGO_ENABLED = 0;
