From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-migrate-enterprise: 1.1.0 -> 1.2.0
Date: Mon, 21 Dec 2026 14:32:41 +0000
Message-ID: <605565.patch.8426a0a48985@nixpkgs.nixlore.dev>
In-Reply-To: <605565@nixpkgs.nixlore.dev>
References: <605565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605565/commits/8426a0a489859f8f6e048d812e15aa4393db4150
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-migrate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
index 365f0e6c68db..fc7c8d00927c 100644
--- a/pkgs/by-name/st/stalwart-migrate/package.nix
+++ b/pkgs/by-name/st/stalwart-migrate/package.nix
@@ -19,16 +19,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart-migrate" + lib.optionalString withEnterprise "-${variant}";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "stalwart-migrate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T2i50ExWmafbBa5yHbH1B3kX7ijsDmqtJfTt2JumTt0=";
+    hash = "sha256-Wh+fzCM1C6Riso1gbsbtR+79r2ZhFp/RiPCMVbFBKBE=";
   };
 
-  cargoHash = "sha256-ri8RSBoS3fYHJ5cGdfUQMjUf7PXYJz+/NThpEjsA/rY=";
+  cargoHash = "sha256-hdJ08hJ+Xr5l/MvCBsLnQ3jbeTP1xubRNTv2EkgSbtk=";
 
   __structuredAttrs = true;
   strictDeps = true;
