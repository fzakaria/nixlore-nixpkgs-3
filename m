From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moon: 2.6.9 -> 2.6.10
Date: Mon, 21 Dec 2026 01:35:56 +0000
Message-ID: <605305.patch.202ac9a7261b@nixpkgs.nixlore.dev>
In-Reply-To: <605305@nixpkgs.nixlore.dev>
References: <605305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605305/commits/202ac9a7261b41350e975e93c753cc40a85597c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index ddbf72971ae2..12bac5d7847c 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moon";
-  version = "2.6.9";
+  version = "2.6.10";
 
   src = fetchFromGitHub {
     owner = "moonrepo";
     repo = "moon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7fJQdBC4GcBY1CeDmF9LaRx8/QNd7APRlOeCHpy9VGY=";
+    hash = "sha256-jwDiGEBe215nbhti0+NQZCDZbqDxiX5pSYbSOqPFuR0=";
   };
 
-  cargoHash = "sha256-iJAncoKmZY5AjighyHtbmLR0KL2yLmlJWx8cOgVhhJc=";
+  cargoHash = "sha256-+HrtqqHrOwH5qEreqH+xHDBgNX5xyUXZGIAIKpdWtu0=";
 
   env = {
     RUSTFLAGS = "-C strip=symbols";
