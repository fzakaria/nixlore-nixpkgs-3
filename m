From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-minimock: 3.4.7 -> 3.5.0
Date: Mon, 14 Dec 2026 20:37:20 +0000
Message-ID: <602477.patch.507fbd42c003@nixpkgs.nixlore.dev>
In-Reply-To: <602477@nixpkgs.nixlore.dev>
References: <602477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602477/commits/507fbd42c003415358bc69726e1df05d12ca3d9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-minimock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-minimock/package.nix b/pkgs/by-name/go/go-minimock/package.nix
index 8bb3196528de..e392443edc97 100644
--- a/pkgs/by-name/go/go-minimock/package.nix
+++ b/pkgs/by-name/go/go-minimock/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-minimock";
-  version = "3.4.7";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "gojuno";
     repo = "minimock";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Dx4m17r7GOdiaV8DzqOXAr32dNCXJyi7gID6GHohKXk=";
+    hash = "sha256-jNdnAMbzOeMIj0phoAiManWes19p110KeUroMaUzih0=";
   };
 
   ldflags = [
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-74bmsixBO5VwLZYRXN9Fx3Mu9BbL4bSF6o0h9QaET1Y=";
+  vendorHash = "sha256-ychdyAxsfm3duPCZKEL/eTLHIsozQ1gOzKHJPh/Fvxg=";
 
   doCheck = true;
 
