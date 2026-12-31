From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galene: 1.2.2 -> 1.2.3
Date: Thu, 31 Dec 2026 22:01:29 +0000
Message-ID: <609970.patch.3e5f5687c9b7@nixpkgs.nixlore.dev>
In-Reply-To: <609970@nixpkgs.nixlore.dev>
References: <609970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609970/commits/3e5f5687c9b7f72da95ecc157af0616e3cfdc7a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galene/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix
index 6883a9682cd2..8c81cf52d86d 100644
--- a/pkgs/by-name/ga/galene/package.nix
+++ b/pkgs/by-name/ga/galene/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "galene";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "jech";
     repo = "galene";
     tag = "galene-${finalAttrs.version}";
-    hash = "sha256-VX/k0Ho092VjL+GIPVDgdlHxLWtTE24QHPMGCLjF6Ew=";
+    hash = "sha256-dt2wKKp04XzhkOLhhWcdU9hMbfSJqKC5ib0ufFidqgs=";
   };
 
   vendorHash = "sha256-v10z9i6sDTXmH6Dp+4O3uAl00dkr9Ig0EaQ2ydQX9as=";
