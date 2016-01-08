From: =?utf-8?q?Steve_M=C3=BCller?= <st.mueller@dzh-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: 5.6.16 -> 5.6.17
Date: Fri, 08 Jan 2016 09:43:37 +0000
Message-ID: <12231.patch.7c54bca12773@nixpkgs.nixlore.dev>
In-Reply-To: <12231@nixpkgs.nixlore.dev>
References: <12231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12231/commits/7c54bca1277345476a6d0cc363daeaa82c266792
X-GitHub-Login: deeky666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 6760b88dac60..a2c2ba9d9312 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -298,8 +298,8 @@ in {
   };
 
   php56 = generic {
-    version = "5.6.16";
-    sha256 = "1bnjpj5vjj2sx80z3x452vhk7bfdl8hbli61byhapgy1ch4z9rjg";
+    version = "5.6.17";
+    sha256 = "0fyxg95m918ngi6lnxyfb4y0ii4f8f5znb5l4axpagp6l5b5zd3p";
   };
 
   php70 = generic {
