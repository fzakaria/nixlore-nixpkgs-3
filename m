From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/88] cargo-expand: 1.0.130 -> 1.0.132
Date: Sun, 04 Oct 2026 18:44:30 +0000
Message-ID: <570239.patch.ef7b13452f50@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/ef7b13452f5049660ca22cd0f3958564e2fa2f95
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-expand/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-expand/package.nix b/pkgs/by-name/ca/cargo-expand/package.nix
index b4d0b5cb20c1..fe357ef24365 100644
--- a/pkgs/by-name/ca/cargo-expand/package.nix
+++ b/pkgs/by-name/ca/cargo-expand/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-expand";
-  version = "1.0.130";
+  version = "1.0.132";
 
   src = fetchFromGitHub {
     owner = "dtolnay";
     repo = "cargo-expand";
     tag = finalAttrs.version;
-    hash = "sha256-ILe+EWXkA7+4bTclpPCqGYLEYw4BNgGnU4iRU/94SE0=";
+    hash = "sha256-IOAOixwJMkbmKJib6x8mls/Vak+MVKvkmuESPmhY0ek=";
   };
 
-  cargoHash = "sha256-6iIG2Hl1+v8OfBdjjWibCE+HENe5b0ewNhJOQenOGdg=";
+  cargoHash = "sha256-lJxf9rXEjRNSe6+eEBv/lmsbgBImMC6xmRK3ZqEsIeA=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
