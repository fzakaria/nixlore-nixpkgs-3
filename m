From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryelang: 0.2.86 -> 0.2.87
Date: Sat, 19 Dec 2026 09:11:58 +0000
Message-ID: <604576.patch.78f90f3adbee@nixpkgs.nixlore.dev>
In-Reply-To: <604576@nixpkgs.nixlore.dev>
References: <604576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604576/commits/78f90f3adbeea2adeff84641346cba23c5e613d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryelang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ry/ryelang/package.nix b/pkgs/by-name/ry/ryelang/package.nix
index ddfea6863cce..c8d5f1c4aa7d 100644
--- a/pkgs/by-name/ry/ryelang/package.nix
+++ b/pkgs/by-name/ry/ryelang/package.nix
@@ -7,14 +7,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "ryelang";
-  version = "0.2.86";
+  version = "0.2.87";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "refaktor";
     repo = "rye";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2lyYMTdxDKmw8EXd9G4OLu8ZjBJEnMES7Qvx1IaJ3/8=";
+    hash = "sha256-OvYtOLHCvW/zSkJDOkUs558jT1vfhCc3qBBQYk5KlPc=";
   };
 
   vendorHash = "sha256-XExmExVxivQhjD8Ttvl4uB03+eqKm4Tj7PqWMKMaXSs=";
