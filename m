From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rush-parallel: 0.11.1 -> 0.12.0
Date: Wed, 30 Dec 2026 08:54:44 +0000
Message-ID: <609344.patch.8945b662e37e@nixpkgs.nixlore.dev>
In-Reply-To: <609344@nixpkgs.nixlore.dev>
References: <609344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609344/commits/8945b662e37e06e2295ef7a2541196d709656ce8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rush-parallel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rush-parallel/package.nix b/pkgs/by-name/ru/rush-parallel/package.nix
index 94a7c02a622d..565dd47f74fe 100644
--- a/pkgs/by-name/ru/rush-parallel/package.nix
+++ b/pkgs/by-name/ru/rush-parallel/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "rush-parallel";
-  version = "0.11.1";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "shenwei356";
     repo = "rush";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B17eFbVpTx9aaSadtnLTzHHbQwSf/6glsm5mfYwiuso=";
+    hash = "sha256-ZKz0uIPFF0rpKIWQ734CAnuXFqqAxJpXT3JwkLijP+8=";
   };
 
-  vendorHash = "sha256-+WykyqJQ5S23GHxvUDZbymrews17Ol9t+Wl6Lq2qVUw=";
+  vendorHash = "sha256-3bjSbJmwXvSntx+OUI9ZtMmRwRpVJWxtiRO0nymf9l8=";
 
   ldflags = [
     "-s"
