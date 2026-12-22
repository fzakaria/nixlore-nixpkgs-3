From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jumpy: add ilkecan to maintainers
Date: Tue, 22 Dec 2026 21:32:52 +0000
Message-ID: <606155.patch.c9e8754245a5@nixpkgs.nixlore.dev>
In-Reply-To: <606155@nixpkgs.nixlore.dev>
References: <606155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606155/commits/c9e8754245a572844ca3fb38dbe297e7aa0c95d2
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jumpy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ju/jumpy/package.nix b/pkgs/by-name/ju/jumpy/package.nix
index 09af50c855b0..d5f802896b75 100644
--- a/pkgs/by-name/ju/jumpy/package.nix
+++ b/pkgs/by-name/ju/jumpy/package.nix
@@ -112,6 +112,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
         # Assets
         cc-by-nc-40
       ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ilkecan ];
   };
 })
