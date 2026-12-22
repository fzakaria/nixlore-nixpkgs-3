From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dufs: 0.47.0 -> 0.48.0
Date: Tue, 22 Dec 2026 03:40:09 +0000
Message-ID: <605837.patch.f719c4e24a94@nixpkgs.nixlore.dev>
In-Reply-To: <605837@nixpkgs.nixlore.dev>
References: <605837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605837/commits/f719c4e24a94e32ab71c3044c6811bb741d6d090
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sigoden/dufs/compare/v0.47.0...v0.48.0
Changelog: https://github.com/sigoden/dufs/blob/v0.48.0/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/du/dufs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dufs/package.nix b/pkgs/by-name/du/dufs/package.nix
index 8c7b03b54d8d..ff03a16b99e4 100644
--- a/pkgs/by-name/du/dufs/package.nix
+++ b/pkgs/by-name/du/dufs/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dufs";
-  version = "0.47.0";
+  version = "0.48.0";
 
   src = fetchFromGitHub {
     owner = "sigoden";
     repo = "dufs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wGRu0E4uAlNtBIZ7C9O0S9VAjQjdn2M0/KV8mqgQWDU=";
+    hash = "sha256-jFXGVWkwdG4tXIx9rv/3ebI9O32nOEvh6MCdYgLSAdU=";
   };
 
-  cargoHash = "sha256-DFJjJ8e3EdNC+4AcSXwNPOvJ6rbb7wZR44gmyZzDI2o=";
+  cargoHash = "sha256-nIcrMCZVVIcsSaCcfGIOV7UblgOEs+qpGvOtIEISOP4=";
 
   nativeBuildInputs = [ installShellFiles ];
 
