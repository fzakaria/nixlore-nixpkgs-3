From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] neverball: added philocalyst to maintainers
Date: Mon, 18 May 2026 22:50:58 +0000
Message-ID: <521749.patch.863a93675320@nixpkgs.nixlore.dev>
In-Reply-To: <521749@nixpkgs.nixlore.dev>
References: <521749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521749/commits/863a93675320203dbbc7ed006955e616c1d35279
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260518225058.ftTg_cYMsIaO-DT1yxmY7ulK96vKm_4kNfLRV3Iruwo@z>

---
 pkgs/by-name/ne/neverball/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neverball/package.nix b/pkgs/by-name/ne/neverball/package.nix
index 580e67bfbaca..8391bf1a590f 100644
--- a/pkgs/by-name/ne/neverball/package.nix
+++ b/pkgs/by-name/ne/neverball/package.nix
@@ -110,7 +110,10 @@ stdenv.mkDerivation (finalAttrs: {
       mit
       gpl3Only
     ];
-    maintainers = with lib.maintainers; [ Rhys-T ];
+    maintainers = with lib.maintainers; [
+      Rhys-T
+      philocalyst
+    ];
     platforms = with lib.platforms; linux ++ darwin;
   };
 })
