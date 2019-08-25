From: "Jai Flack" <jaiflack@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Move en_AU alias to above declaration to match others
Date: Sun, 25 Aug 2019 05:19:23 +0000
Message-ID: <67424.patch.2423123b26a6@nixpkgs.nixlore.dev>
In-Reply-To: <67424@nixpkgs.nixlore.dev>
References: <67424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67424/commits/2423123b26a6757b4ee62b9d8c57bec74299fa15
X-GitHub-Login: Provessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hunspell/dictionaries.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index b9a283d80d2e..4448f64b2cc6 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -312,6 +312,7 @@ in rec {
     };
   };
 
+  en_AU = en-au;
   en-au = mkDictFromWordlist {
     shortName = "en-au";
     shortDescription = "English (Australia)";
@@ -321,7 +322,6 @@ in rec {
       sha256 = "1kp06npl1kd05mm9r52cg2iwc13x02zwqgpibdw15b6x43agg6f5";
     };
   };
-  en_AU = en-au;
 
   en_GB-ise = en-gb-ise;
   en-gb-ise = mkDictFromWordlist {
