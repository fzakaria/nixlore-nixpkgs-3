From: "Saverio Guzzo" <saveriog@spotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ioskeley-mono: v2.1.0 -> v2.2.0
Date: Tue, 29 Dec 2026 21:44:53 +0000
Message-ID: <609143.patch.b2c452ec94ac@nixpkgs.nixlore.dev>
In-Reply-To: <609143@nixpkgs.nixlore.dev>
References: <609143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609143/commits/b2c452ec94ac13a80deffc911e8ffc25bb99d7d7
X-GitHub-Login: saveriogzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229214453.hPEgavvO8IM5WVwsMoP261PjonjVYMMrOzDFQQ1xfHM@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/data/fonts/ioskeley-mono/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/data/fonts/ioskeley-mono/default.nix b/pkgs/data/fonts/ioskeley-mono/default.nix
index 675f037b1075..dac3816567a6 100644
--- a/pkgs/data/fonts/ioskeley-mono/default.nix
+++ b/pkgs/data/fonts/ioskeley-mono/default.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "v2.1.0";
+  version = "v2.2.0";
 
   mkFont =
     {
@@ -57,38 +57,38 @@ in
 {
   # Standard
   standard = mkFont {
-    hash = "sha256-1WGAPwbfSG3fpssUTnHCTVI8eKNHSHWHdfdq4JUQ9ls=";
+    hash = "sha256-kZjfHO6jgTxvoO8IY1vbVOfwfyOK+G7yMvBHAbWQJTA=";
   };
 
   # Term
   term = mkFont {
     variant = "Term";
-    hash = "sha256-Ei6cRAMC9C62X8coHsTMvfPZfloiUp+A4HeT89df3pk=";
+    hash = "sha256-YBEV7pIOzc0zbmjnAEL0EXJ1/X0J/BOBsIyP3lP484A=";
   };
 
   # Term Nerd Font
   term-nf = mkFont {
     variant = "Term";
     isNF = true;
-    hash = "sha256-joAhNADErBErDqTrNelJ0ulGZCN/OUZ1SMYyU++7l6U=";
+    hash = "sha256-5rEQuzmTEW35FxGdPCnqtZGzdXltxQVdRp2F6LAMI74=";
   };
 
   # NL
   nl = mkFont {
     variant = "NL";
-    hash = "sha256-3zqO7W23Zcdz7L8cO0A8oAH0PQqYUNwKiKnAmN/Ja8s=";
+    hash = "sha256-hENSJWqYBRhISIxTs5+fff1mzMbBhCZcdkzn3hqOoC4=";
   };
 
   # NL Nerd Font
   nl-nf = mkFont {
     variant = "NL";
     isNF = true;
-    hash = "sha256-3eTVqMlLx/AF3aoTbQ68Qzhr5nQzWIKt4HWZZsH2yE0=";
+    hash = "sha256-liQriPHtNy0gPDNu6sw2cO3MrMy9aDAa5Qj7beNMuns=";
   };
 
   # Nerd Font Standard
   nf = mkFont {
     isNF = true;
-    hash = "sha256-b0mqhLeDT+uYPYiOKB+cxc5M1TtFkICKAmlcmW3IjDg=";
+    hash = "sha256-58wKG9DnaGKBdqjhue3hd9QEIHTBB6u4vExKCFKTt5g=";
   };
 }
