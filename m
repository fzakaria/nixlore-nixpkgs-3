From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ginkgo: 2.36.0 -> 2.40.1
Date: Wed, 23 Dec 2026 07:32:35 +0000
Message-ID: <606306.patch.d152456b0bb5@nixpkgs.nixlore.dev>
In-Reply-To: <606306@nixpkgs.nixlore.dev>
References: <606306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606306/commits/d152456b0bb5bd2e7b74564fa9704439ecf5684a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/ginkgo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/ginkgo/package.nix b/pkgs/by-name/gi/ginkgo/package.nix
index 389e971d4c9a..e3d7c830e03e 100644
--- a/pkgs/by-name/gi/ginkgo/package.nix
+++ b/pkgs/by-name/gi/ginkgo/package.nix
@@ -8,15 +8,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "ginkgo";
-  version = "2.36.0";
+  version = "2.40.1";
 
   src = fetchFromGitHub {
     owner = "onsi";
     repo = "ginkgo";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-JYhdgI9Z/sdBf1Y/2qNHO3+megRYHXIf8zjM3E/4hnY=";
+    sha256 = "sha256-22spLZZvOFSrxK63nIe+lX5+N0j0se68Sz9sQFoeVSM=";
   };
-  vendorHash = "sha256-3O1B4suAk4tq4D6r2qI9IkiaITd0PvVBj78xrbIDHZ8=";
+  vendorHash = "sha256-7IeplHmyz1VkjP/N30HO9pzlmeniCzLlMv/9Sv4Ho4o=";
 
   # integration tests expect more file changes
   # types tests are missing CodeLocation
