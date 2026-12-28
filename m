From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tldx: 1.6.1 -> 1.7.0
Date: Mon, 28 Dec 2026 02:54:04 +0000
Message-ID: <608315.patch.be541512f0c5@nixpkgs.nixlore.dev>
In-Reply-To: <608315@nixpkgs.nixlore.dev>
References: <608315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608315/commits/be541512f0c58945c8ef84d9c46d23ae1b1a68f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tldx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tl/tldx/package.nix b/pkgs/by-name/tl/tldx/package.nix
index fcbbd109ec1d..c674e93b71bc 100644
--- a/pkgs/by-name/tl/tldx/package.nix
+++ b/pkgs/by-name/tl/tldx/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tldx";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "brandonyoungdev";
     repo = "tldx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KLVxt7/bX8EEfKAnSyoCghNJX9uj16SRVl3urUzxGKg=";
+    hash = "sha256-tD8WmAcMwVv1487BiBrEZF4MvBxDaICCpnZpiO1Z2vQ=";
   };
 
-  vendorHash = "sha256-uikVWlPKslfpjJ2w6mDI6rc8/Md1jrcABcj9yjkilYw=";
+  vendorHash = "sha256-gWIyr7ewpXxrZT3b8c0D8zHWF7ZEuyiFQGiyipEXVdQ=";
 
   ldflags = [
     "-s"
