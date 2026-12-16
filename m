From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshamble: 0.5.1 -> 0.5.2
Date: Wed, 16 Dec 2026 14:20:42 +0000
Message-ID: <603215.patch.47273a1ca349@nixpkgs.nixlore.dev>
In-Reply-To: <603215@nixpkgs.nixlore.dev>
References: <603215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603215/commits/47273a1ca34900a91a6fc72ddbba9057cec68d8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshamble/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/sshamble/package.nix b/pkgs/by-name/ss/sshamble/package.nix
index 9e425722585d..ff47350b8dba 100644
--- a/pkgs/by-name/ss/sshamble/package.nix
+++ b/pkgs/by-name/ss/sshamble/package.nix
@@ -9,16 +9,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "sshamble";
-  version = "0.5.1";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "runZeroInc";
     repo = "sshamble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3MZvCZD4WzyHuGhjoA/fOYJC3LDyjFaUyB7ZeLjqLeE=";
+    hash = "sha256-B5vllE+pcj4bD0lNc3yI+c2vJQQjrWuqweyS3OG6U3M=";
   };
 
-  vendorHash = "sha256-ZQzObWXljkSsjAOnveT6YY+Lzc9oK/JxiFLRKkXHQBc=";
+  vendorHash = "sha256-pEUKpmsKiMi6xITyatM67Nc9aSXjKORNhQvkLBHyQmo=";
 
   # Disabled because tests rely on network requests
   disabledTests = [
