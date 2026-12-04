From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-ceintl.vscode-language-pack-fr: 1.131.2026090407 -> 1.148.2026122615
Date: Fri, 04 Dec 2026 09:28:18 +0000
Message-ID: <597437.patch.39e87c12b366@nixpkgs.nixlore.dev>
In-Reply-To: <597437@nixpkgs.nixlore.dev>
References: <597437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597437/commits/39e87c12b3669549eed628e72ef514bf3de20930
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/language-packs.nix      | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/language-packs.nix b/pkgs/applications/editors/vscode/extensions/language-packs.nix
index 7d1f64a82247..b791cf6473a4 100644
--- a/pkgs/applications/editors/vscode/extensions/language-packs.nix
+++ b/pkgs/applications/editors/vscode/extensions/language-packs.nix
@@ -13,7 +13,7 @@ let
   buildVscodeLanguagePack =
     {
       language,
-      version ? "1.131.2026090407",
+      version ? "1.148.2026122615",
       hash,
     }:
     buildVscodeMarketplaceExtension {
@@ -41,71 +41,71 @@ in
   # French
   vscode-language-pack-fr = buildVscodeLanguagePack {
     language = "fr";
-    hash = "sha256-4Ss5S6Qr26SzCT2V9MjRNaWfq25vvSHfiOJX1wYK4NA=";
+    hash = "sha256-9E8qOP7HbOEGptpNIWEopFvNXaDPAPSV+CR3jEInLEU=";
   };
   # Italian
   vscode-language-pack-it = buildVscodeLanguagePack {
     language = "it";
-    hash = "sha256-SnE4avoYXX1u6u84vgvlQDk/yIPAb6NbnPVRELpjLcA=";
+    hash = "sha256-8hU67ACtkNMLkyIZbS4pdEYbeHd/JT2M1ra10FzXbwM=";
   };
   # German
   vscode-language-pack-de = buildVscodeLanguagePack {
     language = "de";
-    hash = "sha256-sLInJJHtytgQmyL2XsD0P5JwKYeftc7bTqTcdLlO5CE=";
+    hash = "sha256-MAO4H+b9pd9KByacB3zLMopAxbbAP7dmxhpSakJZlwM=";
   };
   # Spanish
   vscode-language-pack-es = buildVscodeLanguagePack {
     language = "es";
-    hash = "sha256-EaBK5Dug09NfU0p7NviXZN57FbLRIvXJQO5EO6ItA+g=";
+    hash = "sha256-9oUc1AIZTn5vU5ok48n5jt7gUcLUu6/P4gFy8LmPnYw=";
   };
   # Russian
   vscode-language-pack-ru = buildVscodeLanguagePack {
     language = "ru";
-    hash = "sha256-7hKXmbdzsufEGudgaX4d3Z7/qQSf0FLDEdJ0LvpedY0=";
+    hash = "sha256-yiIGh4+B5A9SuNNjqM1Kbyaq+9KFLTV1xkhgsPFzQkY=";
   };
   # Chinese (Simplified)
   vscode-language-pack-zh-hans = buildVscodeLanguagePack {
     language = "zh-hans";
-    hash = "sha256-C5fytxmwx5iL2v+PPgI8NCL+7/DbVjeav68MMf4X74M=";
+    hash = "sha256-XNAoHp2uONoXZMmAiocJNIiHEKcbWAQfF96F5YsRuQE=";
   };
   # Chinese (Traditional)
   vscode-language-pack-zh-hant = buildVscodeLanguagePack {
     language = "zh-hant";
-    hash = "sha256-FzZMOgoS0mRbMSvcOmcs4Yi9YJTMH4thWy3qkxUGnGQ=";
+    hash = "sha256-wJD69RdXZ4638osTu75OgrTTt7uSKOpNXIuQQsBR6UM=";
   };
   # Japanese
   vscode-language-pack-ja = buildVscodeLanguagePack {
     language = "ja";
-    hash = "sha256-plmz6Q9Q23OQjqe45iHVMxLn2g51HsdK26gyduoZebo=";
+    hash = "sha256-2kaAIaY1eOC7Z9E+4jhbtBbTbwaCkFGQYZrAn1CE8XM=";
   };
   # Korean
   vscode-language-pack-ko = buildVscodeLanguagePack {
     language = "ko";
-    hash = "sha256-bbfLl+kuBiDHYbD2KQhL9Ys+LYGMTtBczdt6Pm8bY9M=";
+    hash = "sha256-ACRMteFgidwQtgaLDpYyVEXOdlAbObygWK++2dYFd8o=";
   };
   # Czech
   vscode-language-pack-cs = buildVscodeLanguagePack {
     language = "cs";
-    hash = "sha256-z4LYvyJ/h4Apr7bDh9AvSqWQpF5K0MiycsppxTPQD5E=";
+    hash = "sha256-NT6uSidWGdlJMuwMW8PIYndfffdz5RncdK/1UDZbEKk=";
   };
   # Portuguese (Brazil)
   vscode-language-pack-pt-br = buildVscodeLanguagePack {
     language = "pt-BR";
-    hash = "sha256-wJsu9rEnM3XRjxnmi4w8E9GqgfBH2B2LbhYvA5V+T5E=";
+    hash = "sha256-usAGEYwgjLRCWXRjG6+c7Ecm2ezjIrog1BLCq3bbsyc=";
   };
   # Turkish
   vscode-language-pack-tr = buildVscodeLanguagePack {
     language = "tr";
-    hash = "sha256-5FhpCA4STYz0GBLlTNe7EJdbRtVQQ+UgVwTIMkJusUI=";
+    hash = "sha256-oIsbOUj3islk40gbIIuxLpg/jCmqn4GmCRlQzgM7Na4=";
   };
   # Polish
   vscode-language-pack-pl = buildVscodeLanguagePack {
     language = "pl";
-    hash = "sha256-5NAA4+xT/omDGdVV+pI5Vyh+zaL6UyoSeLo7h8CgnwA=";
+    hash = "sha256-lTZN/eRqPpx9DH6ZdPLd/hY74ZIhSJe7CclF0qWTKU4=";
   };
   # Pseudo Language
   vscode-language-pack-qps-ploc = buildVscodeLanguagePack {
     language = "qps-ploc";
-    hash = "sha256-GlNEqOug+3iTk6eTsXKoQSr4lkQs5XaYisC7IyZGpyU=";
+    hash = "sha256-KtnJueG94O1I7imZt3idFY3qHr+J2MOqr6bLzgj97dY=";
   };
 }
