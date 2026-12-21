From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cel-go: 0.33.4 -> 0.33.5
Date: Mon, 21 Dec 2026 18:58:15 +0000
Message-ID: <605654.patch.37afaf386d04@nixpkgs.nixlore.dev>
In-Reply-To: <605654@nixpkgs.nixlore.dev>
References: <605654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605654/commits/37afaf386d04a211d99b738c67e455039a90fd9f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 562ae7489af066d04a01af5df5263d3e888f676f)
---
 pkgs/by-name/ce/cel-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/cel-go/package.nix b/pkgs/by-name/ce/cel-go/package.nix
index ffe0bab84faf..c831eb18681e 100644
--- a/pkgs/by-name/ce/cel-go/package.nix
+++ b/pkgs/by-name/ce/cel-go/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "cel-go";
-  version = "0.33.4";
+  version = "0.33.5";
 
   src = fetchFromGitHub {
     owner = "cel-expr";
     repo = "cel-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dbUBqU3HXkPD/rTKheaaDc9vWqZsYJvuQwvAcraTBzg=";
+    hash = "sha256-R5lbjzqSuRGU+0SBazX3KLEF5OLT3I0LIgPT7I1AQd8=";
   };
 
   modRoot = "repl";
 
-  vendorHash = "sha256-V0gXuZMjGZfk0ef7vZSjRxfgoNaXjWZzMktBk8+84+Q=";
+  vendorHash = "sha256-XiEaPw94GwMEwknCrU/znBwn0NYxWxB3DqektaC/uQM=";
 
   subPackages = [
     "main"
