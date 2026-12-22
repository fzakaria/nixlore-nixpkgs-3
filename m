From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-chef: 0.1.78 -> 0.1.79
Date: Tue, 22 Dec 2026 17:55:40 +0000
Message-ID: <606051.patch.a9d7fe0d9cda@nixpkgs.nixlore.dev>
In-Reply-To: <606051@nixpkgs.nixlore.dev>
References: <606051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606051/commits/a9d7fe0d9cda051d3ce072da00dd0ab2dbfe65af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-chef/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-chef/package.nix b/pkgs/by-name/ca/cargo-chef/package.nix
index 23f14bdbec5f..f959e648a38e 100644
--- a/pkgs/by-name/ca/cargo-chef/package.nix
+++ b/pkgs/by-name/ca/cargo-chef/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-chef";
-  version = "0.1.78";
+  version = "0.1.79";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-gFtmKaznJNlmhlCzpHraEdZfDV5fAwYVphJo29qcftw=";
+    hash = "sha256-4fOHg4fibSosMHkTu441d6Evw/Gt/tOXpw/clib+quM=";
   };
 
-  cargoHash = "sha256-m29qIc/TsmropBMFeyEPIWwQgFh9PKqUexFRrbGFHSg=";
+  cargoHash = "sha256-TV/0jX+hk83NVi6WM5UHnLjymClFYt06MUh7yny/Rd8=";
 
   meta = {
     description = "Cargo-subcommand to speed up Rust Docker builds using Docker layer caching";
