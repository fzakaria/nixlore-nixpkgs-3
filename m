From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-ceintl.vscode-language-pack-fr: 1.131.2026090407 -> 1.148.2026121217
Date: Fri, 04 Dec 2026 09:28:18 +0000
Message-ID: <597437.patch.f4a20513ce3f@nixpkgs.nixlore.dev>
In-Reply-To: <597437@nixpkgs.nixlore.dev>
References: <597437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597437/commits/f4a20513ce3fc4a7eb79c4e98ae5c25113765168
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/language-packs.nix      | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/language-packs.nix b/pkgs/applications/editors/vscode/extensions/language-packs.nix
index 7d1f64a82247..926fbaaa6721 100644
--- a/pkgs/applications/editors/vscode/extensions/language-packs.nix
+++ b/pkgs/applications/editors/vscode/extensions/language-packs.nix
@@ -13,7 +13,7 @@ let
   buildVscodeLanguagePack =
     {
       language,
-      version ? "1.131.2026090407",
+      version ? "1.148.2026121217",
       hash,
     }:
     buildVscodeMarketplaceExtension {
@@ -41,71 +41,71 @@ in
   # French
   vscode-language-pack-fr = buildVscodeLanguagePack {
     language = "fr";
-    hash = "sha256-4Ss5S6Qr26SzCT2V9MjRNaWfq25vvSHfiOJX1wYK4NA=";
+    hash = "sha256-BOub3NLCFnCGOdLngGsJkvo4BeGQo/p+iBFE07Nv408=";
   };
   # Italian
   vscode-language-pack-it = buildVscodeLanguagePack {
     language = "it";
-    hash = "sha256-SnE4avoYXX1u6u84vgvlQDk/yIPAb6NbnPVRELpjLcA=";
+    hash = "sha256-5OGWFt1ivQZTSSR8JnEfM5GYWBe2KyGZUrkMdzAdkz0=";
   };
   # German
   vscode-language-pack-de = buildVscodeLanguagePack {
     language = "de";
-    hash = "sha256-sLInJJHtytgQmyL2XsD0P5JwKYeftc7bTqTcdLlO5CE=";
+    hash = "sha256-LxU9M23VPPZHKoDa7oIC6FTPqB3nmRm3DDVcv8em8d4=";
   };
   # Spanish
   vscode-language-pack-es = buildVscodeLanguagePack {
     language = "es";
-    hash = "sha256-EaBK5Dug09NfU0p7NviXZN57FbLRIvXJQO5EO6ItA+g=";
+    hash = "sha256-8/4VwSjNT8HVWN9bIgeRTxcsl1o7Grq/dgUTHouZuqQ=";
   };
   # Russian
   vscode-language-pack-ru = buildVscodeLanguagePack {
     language = "ru";
-    hash = "sha256-7hKXmbdzsufEGudgaX4d3Z7/qQSf0FLDEdJ0LvpedY0=";
+    hash = "sha256-GBUewtUGG7Obq13Jyu9hn8X5XAfZ4AzORnH2Dv9PWlY=";
   };
   # Chinese (Simplified)
   vscode-language-pack-zh-hans = buildVscodeLanguagePack {
     language = "zh-hans";
-    hash = "sha256-C5fytxmwx5iL2v+PPgI8NCL+7/DbVjeav68MMf4X74M=";
+    hash = "sha256-UdZtbz09XCQkJyzT9vQjRI9koRs1xARhhxqYDtd9dT4=";
   };
   # Chinese (Traditional)
   vscode-language-pack-zh-hant = buildVscodeLanguagePack {
     language = "zh-hant";
-    hash = "sha256-FzZMOgoS0mRbMSvcOmcs4Yi9YJTMH4thWy3qkxUGnGQ=";
+    hash = "sha256-3v8AncoF/8w/7KpwLP+Eu0bTng2OjTHkFIA7n9/UHy4=";
   };
   # Japanese
   vscode-language-pack-ja = buildVscodeLanguagePack {
     language = "ja";
-    hash = "sha256-plmz6Q9Q23OQjqe45iHVMxLn2g51HsdK26gyduoZebo=";
+    hash = "sha256-XtLIcKuPJCo0URs7eyT9G6bXYBfr0LhPLI8XVj9rhuY=";
   };
   # Korean
   vscode-language-pack-ko = buildVscodeLanguagePack {
     language = "ko";
-    hash = "sha256-bbfLl+kuBiDHYbD2KQhL9Ys+LYGMTtBczdt6Pm8bY9M=";
+    hash = "sha256-3jYO42i58PIe4g3Q8vIXbIQy2T4xNRWmflBYAh1txYk=";
   };
   # Czech
   vscode-language-pack-cs = buildVscodeLanguagePack {
     language = "cs";
-    hash = "sha256-z4LYvyJ/h4Apr7bDh9AvSqWQpF5K0MiycsppxTPQD5E=";
+    hash = "sha256-whGSeNHPqcCowAAyvh3zYhyf5Yhvk6O1ZAYbnPlvUQM=";
   };
   # Portuguese (Brazil)
   vscode-language-pack-pt-br = buildVscodeLanguagePack {
     language = "pt-BR";
-    hash = "sha256-wJsu9rEnM3XRjxnmi4w8E9GqgfBH2B2LbhYvA5V+T5E=";
+    hash = "sha256-EpgOEmul+Klna9sI8il2Fv8Q7aCzLP2JeKXE2EFEniY=";
   };
   # Turkish
   vscode-language-pack-tr = buildVscodeLanguagePack {
     language = "tr";
-    hash = "sha256-5FhpCA4STYz0GBLlTNe7EJdbRtVQQ+UgVwTIMkJusUI=";
+    hash = "sha256-nsGc+ua6EVXde0DamAAcFQwFgQIa/vLV/F+rEaIHbVw=";
   };
   # Polish
   vscode-language-pack-pl = buildVscodeLanguagePack {
     language = "pl";
-    hash = "sha256-5NAA4+xT/omDGdVV+pI5Vyh+zaL6UyoSeLo7h8CgnwA=";
+    hash = "sha256-7ztfgNAWXwiOTfEa0nuqoKTnSpZRqYxcZb4xGw8fdFE=";
   };
   # Pseudo Language
   vscode-language-pack-qps-ploc = buildVscodeLanguagePack {
     language = "qps-ploc";
-    hash = "sha256-GlNEqOug+3iTk6eTsXKoQSr4lkQs5XaYisC7IyZGpyU=";
+    hash = "sha256-/o2CxH2VwlGupRqxbhYInGgBWAGgNMjyLuIqMsgYIZA=";
   };
 }
