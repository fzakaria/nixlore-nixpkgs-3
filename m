From: "Vincent Ambo" <tazjin@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdbook: fix license entry (actually MPL 2.0)
Date: Sun, 04 Aug 2019 00:11:59 +0000
Message-ID: <65890.patch.52ffaefb6d86@nixpkgs.nixlore.dev>
In-Reply-To: <65890@nixpkgs.nixlore.dev>
References: <65890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65890/commits/52ffaefb6d86a33bb2f2456a6313dc78940a873e
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdbook/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/mdbook/default.nix b/pkgs/tools/text/mdbook/default.nix
index 68e418a9e8f7..de395f183d18 100644
--- a/pkgs/tools/text/mdbook/default.nix
+++ b/pkgs/tools/text/mdbook/default.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
   meta = with stdenv.lib; {
     description = "Create books from MarkDown";
     homepage = https://github.com/rust-lang-nursery/mdbook;
-    license = [ licenses.asl20 licenses.mit ];
+    license = [ licenses.mpl20 ];
     maintainers = [ maintainers.havvy ];
     platforms = platforms.all;
   };
