From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] !fixup indent
Date: Mon, 29 Apr 2019 05:18:23 +0000
Message-ID: <60405.patch.8c3174195c1d@nixpkgs.nixlore.dev>
In-Reply-To: <60405@nixpkgs.nixlore.dev>
References: <60405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60405/commits/8c3174195c1d39017d5d9b7f5e50d5c0d4f7c974
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index b972705f8726..fb7e163dbe7f 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -37,16 +37,16 @@ rec {
   };
 
   formulahendry.auto-close-tag = buildVscodeMarketplaceExtension {
-     mktplcRef = {
-       name = "auto-close-tag";
-       publisher = "formulahendry";
-       version = "0.5.6";
-       sha256 = "058jgmllqb0j6gg5anghdp35nkykii28igfcwqgh4bp10pyvspg0";
-     };
-     meta = {
-       license = stdenv.lib.licenses.mit;
-     };
-   };
+    mktplcRef = {
+      name = "auto-close-tag";
+      publisher = "formulahendry";
+      version = "0.5.6";
+      sha256 = "058jgmllqb0j6gg5anghdp35nkykii28igfcwqgh4bp10pyvspg0";
+    };
+    meta = {
+      license = stdenv.lib.licenses.mit;
+    };
+  };
 
   justusadam.language-haskell = buildVscodeMarketplaceExtension {
     mktplcRef = {
