From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbfc-linux: 0.5.4 -> 1.1.0
Date: Tue, 22 Dec 2026 08:38:05 +0000
Message-ID: <605918.patch.077b7c96c9f7@nixpkgs.nixlore.dev>
In-Reply-To: <605918@nixpkgs.nixlore.dev>
References: <605918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605918/commits/077b7c96c9f7194fd8e2cb6ab75d0ff7bfc4af7f
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nbfc-linux/nbfc-linux/compare/0.5.4...1.1.0
---
 pkgs/by-name/nb/nbfc-linux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nb/nbfc-linux/package.nix b/pkgs/by-name/nb/nbfc-linux/package.nix
index f60301d1222e..29af7b2f8af5 100644
--- a/pkgs/by-name/nb/nbfc-linux/package.nix
+++ b/pkgs/by-name/nb/nbfc-linux/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nbfc-linux";
-  version = "0.5.4";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "nbfc-linux";
     repo = "nbfc-linux";
     tag = finalAttrs.version;
-    hash = "sha256-h+fdZ7U0jAfN4c41KVm7+519yzBzO6p/B5xQgOWJwwM=";
+    hash = "sha256-UbMsBF0/Ie+A8mOAlLWpZ4U1+fGYIoT5vPS1akk45n8=";
   };
 
   nativeBuildInputs = [
