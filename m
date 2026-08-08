From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/45] vscode-extensions.ms-python.python: 2026.10.0 -> 2026.14.0
Date: Sat, 08 Aug 2026 19:58:14 +0000
Message-ID: <550583.patch.151bb9efe7e7@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/151bb9efe7e7f14819464dadd0adf56740fc79b6
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-python.python/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
index d88989b0b40d..a903d22a747d 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
@@ -15,15 +15,15 @@
 let
   supported = {
     x86_64-linux = {
-      hash = "sha256-moTecxtiLuRA4L2XmWX2p1d6+ki+psPUJX2IZe/HR4A=";
+      hash = "sha256-PFmvXxQUN5MCpYRDb+I8FzXOKGn+7wY1Bdhb+WnARAo=";
       arch = "linux-x64";
     };
     aarch64-linux = {
-      hash = "sha256-IYRyvDR4HCCcK1TpUNPZ7GjHelefPBi0xPHJlG14uDg=";
+      hash = "sha256-6FOBwgYnGXIWbDaN92/AuS8K9h93KnrZ8QrOXS4nyEA=";
       arch = "linux-arm64";
     };
     aarch64-darwin = {
-      hash = "sha256-HA3Fo+p4Y9y2ZzMY2OL1d/G8yDmRRm+hizKGI+V2qC8=";
+      hash = "sha256-GM5cBeyGjwexlZZg/qWaXX3Nt0LsmyMVnpwtQTaqJmk=";
       arch = "darwin-arm64";
     };
   };
@@ -37,7 +37,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = base // {
     name = "python";
     publisher = "ms-python";
-    version = "2026.10.0";
+    version = "2026.14.0";
   };
 
   buildInputs = [ icu ];
