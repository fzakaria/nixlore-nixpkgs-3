From: "Daniel Akhterov" <akhterovd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Change maintainer to myself
Date: Mon, 03 Jun 2019 01:22:13 +0000
Message-ID: <62557.patch.de77922751f8@nixpkgs.nixlore.dev>
In-Reply-To: <62557@nixpkgs.nixlore.dev>
References: <62557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62557/commits/de77922751f88f53f464e8814e0a6ced93f91128
X-GitHub-Login: janaakhterov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/rusty-tags/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/rusty-tags/default.nix b/pkgs/development/tools/misc/rusty-tags/default.nix
index da6b3fa3dc46..c8696c1c7d59 100644
--- a/pkgs/development/tools/misc/rusty-tags/default.nix
+++ b/pkgs/development/tools/misc/rusty-tags/default.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage rec {
     description = "Create ctags/etags for a cargo project and all of its dependencies";
     homepage = https://github.com/dan-t/rusty-tags;
     license = with licenses; [ bsd3 ];
-    maintainers = with maintainers; [ dan-t ];
+    maintainers = with maintainers; [ danielakhterov ];
     platforms = platforms.all;
   };
 }
