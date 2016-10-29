From: "Christine Koppelt" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nodejs: set default to v6
Date: Sat, 29 Oct 2016 21:29:44 +0000
Message-ID: <19980.patch.caa10b72333a@nixpkgs.nixlore.dev>
In-Reply-To: <19980@nixpkgs.nixlore.dev>
References: <19980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19980/commits/caa10b72333a7cf182001aa1a5fe94ccdf81aaf1
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc0d7f1f6063..ac920dff74dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2425,7 +2425,7 @@ in
     libtool = darwin.cctools;
   };
 
-  nodejs = nodejs-4_x;
+  nodejs = nodejs-6_x;
 
   nodePackages_6_x = callPackage ../development/node-packages/default-v6.nix {
     nodejs = pkgs.nodejs-6_x;
