From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokrazy: 0-unstable-2026-12-03 -> 0-unstable-2026-12-19
Date: Sat, 19 Dec 2026 13:30:09 +0000
Message-ID: <604657.patch.89576567dc6c@nixpkgs.nixlore.dev>
In-Reply-To: <604657@nixpkgs.nixlore.dev>
References: <604657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604657/commits/89576567dc6c430a69aa4546f9ae62d9c4673a43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokrazy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gokrazy/package.nix b/pkgs/by-name/go/gokrazy/package.nix
index 07948a9eac78..82e9d4e2860c 100644
--- a/pkgs/by-name/go/gokrazy/package.nix
+++ b/pkgs/by-name/go/gokrazy/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gokrazy";
-  version = "0-unstable-2026-12-03";
+  version = "0-unstable-2026-12-19";
 
   src = fetchFromGitHub {
     owner = "gokrazy";
     repo = "tools";
-    rev = "0f250056ba65aefcf3cb78b39e2c30e5d0925ba4";
-    hash = "sha256-Ju9Ap3m8EI95zb/R3vQvjhU4/8222V5TGYJdSXknnrQ=";
+    rev = "56a452ada30f8d590351434cb425e2a984fd5755";
+    hash = "sha256-Fr0Y1sRvZ52sxJhDZUopD7qbVtjBdZ+fe71pDcJCuKY=";
   };
 
-  vendorHash = "sha256-zd9jBCspfLFUhIHnOrqbuxGoJAIgDmBuQuLf3mSlSRg=";
+  vendorHash = "sha256-0OxtQu1ORM0UgAbdc5j9ODgrD24MGZtA5D/3Ipq+LfQ=";
 
   ldflags = [
     "-s"
