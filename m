From: "Tom Saeger" <tom.saeger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixup description of ripgrep.
Date: Thu, 15 Dec 2016 23:43:00 +0000
Message-ID: <21193.patch.e0e1bdc25c46@nixpkgs.nixlore.dev>
In-Reply-To: <21193@nixpkgs.nixlore.dev>
References: <21193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21193/commits/e0e1bdc25c46abdeec359560b8ec1f7b10521cf3
X-GitHub-Login: tsaeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ripgrep/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
index 3c2ef2e9533a..bcf9312e9515 100644
--- a/pkgs/tools/text/ripgrep/default.nix
+++ b/pkgs/tools/text/ripgrep/default.nix
@@ -16,7 +16,7 @@ buildRustPackage rec {
   depsSha256 = "10f7pkgaxwizl7kzhkry7wx1rgm9wsybwkk92myc29s7sqir2mx4";
 
   meta = with stdenv.lib; {
-    description = "An untility that combines the usability of The Silver Searcher with the raw speed of grep";
+    description = "A utility that combines the usability of The Silver Searcher with the raw speed of grep";
     homepage = https://github.com/BurntSushi/ripgrep;
     license = with licenses; [ unlicense ];
     maintainers = [ maintainers.tailhook ];
