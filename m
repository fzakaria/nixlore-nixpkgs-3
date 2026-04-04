From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoekt: 0-unstable-2026-03-25 -> 0-unstable-2026-12-11
Date: Sat, 04 Apr 2026 04:44:19 +0000
Message-ID: <506496.patch.507c0c963f59@nixpkgs.nixlore.dev>
In-Reply-To: <506496@nixpkgs.nixlore.dev>
References: <506496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506496/commits/507c0c963f594d4a3336fe357753a1e16078c48a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoekt/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zo/zoekt/package.nix b/pkgs/by-name/zo/zoekt/package.nix
index c015ce038bc9..4caa99d6845e 100644
--- a/pkgs/by-name/zo/zoekt/package.nix
+++ b/pkgs/by-name/zo/zoekt/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule {
   pname = "zoekt";
-  version = "0-unstable-2026-03-25";
+  version = "0-unstable-2026-12-11";
 
   src = fetchFromGitHub {
     owner = "sourcegraph";
     repo = "zoekt";
-    rev = "a0f5789d25cb80a36bfb0b85cde2f004880bcbeb";
-    hash = "sha256-y1BskdsrPrIRDFj9n7H6Dl17tS+4epwvShMe/i1I7KA=";
+    rev = "273b279f1963225e474de2225f1867f2d3d45393";
+    hash = "sha256-KJJ4Y8Q7WiBYKS1LvYQQULyI2eoBMfQeQ8cvPBcDliA=";
   };
 
-  vendorHash = "sha256-WaO8/33pPmGh6tO/poD5epBknZjyzydG9dRuD67dYEw=";
+  vendorHash = "sha256-N5APkUr+XqGvGjFLULcfkEsxcCEVVq71+NS5+JuYAg0=";
 
   nativeCheckInputs = [
     gitMinimal
