From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ox: 0.7.7 -> 0.8.0
Date: Tue, 15 Dec 2026 08:01:22 +0000
Message-ID: <602675.patch.73df3769c6cc@nixpkgs.nixlore.dev>
In-Reply-To: <602675@nixpkgs.nixlore.dev>
References: <602675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602675/commits/73df3769c6ccb1b43252c739bddac0087aad0284
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/ox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/ox/package.nix b/pkgs/by-name/ox/ox/package.nix
index d514553a5f67..479b634d577b 100644
--- a/pkgs/by-name/ox/ox/package.nix
+++ b/pkgs/by-name/ox/ox/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ox";
-  version = "0.7.7";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "curlpipe";
     repo = "ox";
     tag = finalAttrs.version;
-    hash = "sha256-h4oC+TRLPKgXid4YIn2TdTxgEBvbBDy66jfbyA5ia4o=";
+    hash = "sha256-qVFEQ8t6zbhZySVqgQLFk/9LRB9R21YJESC3N4QBybg=";
   };
 
-  cargoHash = "sha256-Vf5Y/rXykaYkrnTjVMShnGYikDIu2b1l2oDOiB0O95I=";
+  cargoHash = "sha256-0t6Dqu1MctwtFEh2YCxS5cIFsyCheKu/zjVxMSPZ7wQ=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
