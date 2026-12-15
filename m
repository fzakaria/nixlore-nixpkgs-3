From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] putzen: 3.3.3 -> 3.3.4
Date: Tue, 15 Dec 2026 16:11:05 +0000
Message-ID: <602832.patch.09ee6adac103@nixpkgs.nixlore.dev>
In-Reply-To: <602832@nixpkgs.nixlore.dev>
References: <602832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602832/commits/09ee6adac103b7c480fb48cdc224b8365f3ea5f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/putzen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/putzen/package.nix b/pkgs/by-name/pu/putzen/package.nix
index b6e347e1f644..0f4f373e41d4 100644
--- a/pkgs/by-name/pu/putzen/package.nix
+++ b/pkgs/by-name/pu/putzen/package.nix
@@ -9,16 +9,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "putzen";
-  version = "3.3.3";
+  version = "3.3.4";
 
   src = fetchFromGitHub {
     owner = "sassman";
     repo = "putzen-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lxMePdG8R8JHI1Rn7RkrSZK2Od/AGjsQNr9DxFbjR6U=";
+    hash = "sha256-ZtFwBWPn7PrUw0iWhBGUQYB8CwX59mO68zeTftN18pQ=";
   };
 
-  cargoHash = "sha256-kp1p2JxcQnLfRA4utiKm7uWjZ1RbbV1uGDf6jO5GCQg=";
+  cargoHash = "sha256-FFqinh6wIyMI+UukU3BpdX5EL96HSHm0MwQvtlvIOuw=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
