From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bee: 2.8.3 -> 2.8.5
Date: Mon, 14 Dec 2026 15:41:52 +0000
Message-ID: <602367.patch.46575416ba4f@nixpkgs.nixlore.dev>
In-Reply-To: <602367@nixpkgs.nixlore.dev>
References: <602367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602367/commits/46575416ba4ff10d239336cab8f30da86afc0fbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bee/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bee/package.nix b/pkgs/by-name/be/bee/package.nix
index 520ce37b89e5..4524e5ad4089 100644
--- a/pkgs/by-name/be/bee/package.nix
+++ b/pkgs/by-name/be/bee/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "bee";
-  version = "2.8.3";
+  version = "2.8.5";
 
   src = fetchFromGitHub {
     owner = "ethersphere";
     repo = "bee";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YVXBXF4iXMn8vkrNVXmpfH2OWHqa4UnCUXeEbQQyiD4=";
+    hash = "sha256-KvgO7naiZfkuVIvibg/kPg8ms37Ti15gNCST29I+/9k=";
   };
 
-  vendorHash = "sha256-8tTZxn7c5qjdCdJESbpCVHPCKepe4xqb3rtQMYAokjM=";
+  vendorHash = "sha256-pNPjlTkEF9T9Jhg64cCr1tbu5VU8qrzu8eO/tQ+H4Gc=";
 
   subPackages = [ "cmd/bee" ];
 
