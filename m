From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpak: 2.14.20 -> 2.14.26
Date: Wed, 16 Dec 2026 07:03:59 +0000
Message-ID: <603090.patch.45ffcdec8fe1@nixpkgs.nixlore.dev>
In-Reply-To: <603090@nixpkgs.nixlore.dev>
References: <603090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603090/commits/45ffcdec8fe19449624768f0e6b9675eaf1b3e83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpak/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cp/cpak/package.nix b/pkgs/by-name/cp/cpak/package.nix
index 577f796f237e..fe0e1c9d1e3e 100644
--- a/pkgs/by-name/cp/cpak/package.nix
+++ b/pkgs/by-name/cp/cpak/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "cpak";
-  version = "2.14.20";
+  version = "2.14.26";
 
   src = fetchFromGitHub {
     owner = "Containerpak";
     repo = "cpak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ivVN6ccA/52cmA0IjsdQQxSAH4vE7MVVv5yzfv8lTOw=";
+    hash = "sha256-6xVE3UKwsl2RHF3E1Qz9gunGQ3YqFOVgA5nHViTzoIs=";
   };
 
-  vendorHash = "sha256-lxRSKn7Edlw/lyHDJhkSMdSZsUxqwXIW8jwa/CIqWgM=";
+  vendorHash = "sha256-dserGIz81E6YGznhkJ0CUVdnMh/1T3HEM1KvlmVvK5s=";
 
   subPackages = [
     "."
