From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-go: 1.9.7 -> 1.10.0
Date: Tue, 15 Dec 2026 12:31:08 +0000
Message-ID: <602749.patch.a808a93c52a7@nixpkgs.nixlore.dev>
In-Reply-To: <602749@nixpkgs.nixlore.dev>
References: <602749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602749/commits/a808a93c52a7723c10b3b81e59bd1c38d39f5ab9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215123108.xnQYBdVSmjYDJ6NYt4YE3aoQBsbLT_glaaKSfHTcB1I@z>

---
 pkgs/by-name/wi/wiki-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wiki-go/package.nix b/pkgs/by-name/wi/wiki-go/package.nix
index 8a1686b52939..e206762172f4 100644
--- a/pkgs/by-name/wi/wiki-go/package.nix
+++ b/pkgs/by-name/wi/wiki-go/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "wiki-go";
-  version = "1.9.7";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "leomoon-studios";
     repo = "wiki-go";
     tag = "v${version}";
-    hash = "sha256-VQ3wncN6Vtb58cj6ofOD8246owAv19aHh9//pvz1jrk=";
+    hash = "sha256-rWpameStVNFAvcBOdHLdWnhjMrTML87x7/i61T9Fy9M=";
   };
 
   vendorHash = null;
