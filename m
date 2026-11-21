From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] cargo-expand: 1.0.129 -> 1.0.130
Date: Sat, 21 Nov 2026 12:31:48 +0000
Message-ID: <591265.patch.5580c4f70158@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/5580c4f70158d67c3dbdb2a2b3ab67dbaced2d80
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-expand/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-expand/package.nix b/pkgs/by-name/ca/cargo-expand/package.nix
index 912d1db1770c..b4d0b5cb20c1 100644
--- a/pkgs/by-name/ca/cargo-expand/package.nix
+++ b/pkgs/by-name/ca/cargo-expand/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-expand";
-  version = "1.0.129";
+  version = "1.0.130";
 
   src = fetchFromGitHub {
     owner = "dtolnay";
     repo = "cargo-expand";
     tag = finalAttrs.version;
-    hash = "sha256-zbafhZYAx41Sr5tGnbsNlMG2sI9xYXgZoQoC+sqf4KE=";
+    hash = "sha256-ILe+EWXkA7+4bTclpPCqGYLEYw4BNgGnU4iRU/94SE0=";
   };
 
-  cargoHash = "sha256-SOmmhL2aEpwXh+Sn1M/YfPR7bLpnjC/8m3Jv+tMrU+A=";
+  cargoHash = "sha256-6iIG2Hl1+v8OfBdjjWibCE+HENe5b0ewNhJOQenOGdg=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
