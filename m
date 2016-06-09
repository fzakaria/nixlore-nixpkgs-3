From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] go: make 1.6 default
Date: Thu, 09 Jun 2016 16:27:53 +0000
Message-ID: <16093.patch.2a258d13ade7@nixpkgs.nixlore.dev>
In-Reply-To: <16093@nixpkgs.nixlore.dev>
References: <16093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16093/commits/2a258d13ade7533aa37bffcdd2ce0cea67309483
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0f815c893ac..e63123688967 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4549,7 +4549,7 @@ in
     inherit (darwin.apple_sdk.frameworks) Security Foundation;
   };
 
-  go = self.go_1_5;
+  go = self.go_1_6;
 
   go-repo-root = (callPackage ../development/tools/go-repo-root { }).bin;
 
