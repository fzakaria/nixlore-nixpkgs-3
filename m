From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poutine: 1.1.6 -> 1.1.7
Date: Mon, 14 Dec 2026 19:39:36 +0000
Message-ID: <602440.patch.62ec49d2db14@nixpkgs.nixlore.dev>
In-Reply-To: <602440@nixpkgs.nixlore.dev>
References: <602440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602440/commits/62ec49d2db14840d45fde1a32bb5d67c79457d58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poutine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/poutine/package.nix b/pkgs/by-name/po/poutine/package.nix
index 002e80ad53f1..61f404a51820 100644
--- a/pkgs/by-name/po/poutine/package.nix
+++ b/pkgs/by-name/po/poutine/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "poutine";
-  version = "1.1.6";
+  version = "1.1.7";
 
   src = fetchFromGitHub {
     owner = "boostsecurityio";
     repo = "poutine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jiIjim17x9Q6e5+XSR6xHYg/VOJILfCeLRXdEopQwKE=";
+    hash = "sha256-w9lWyv71rcgeF4jzV3mtMLAdoGABZqM/4N2Mv0SjfWA=";
   };
 
-  vendorHash = "sha256-Ktsk01YqBHVZDOu+Xp1p3sVDwqozl35iLYbVavpiWq0=";
+  vendorHash = "sha256-2boC0tN0kXvbSbIrhGNUNh5FYR0tazDQgS+Hu6WeZRw=";
 
   ldflags = [
     "-s"
