From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basedpyright: 1.40.2 -> 1.40.3
Date: Wed, 30 Dec 2026 07:52:42 +0000
Message-ID: <609329.patch.69068bac7184@nixpkgs.nixlore.dev>
In-Reply-To: <609329@nixpkgs.nixlore.dev>
References: <609329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609329/commits/69068bac71843672eadfd68f3e23316c14e9f6ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basedpyright/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
index 8d4bfea7ec24..75f67543b310 100644
--- a/pkgs/by-name/ba/basedpyright/package.nix
+++ b/pkgs/by-name/ba/basedpyright/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "basedpyright";
-  version = "1.40.2";
+  version = "1.40.3";
 
   src = fetchFromGitHub {
     owner = "detachhead";
     repo = "basedpyright";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HiF6TaZWuRisPBJ8a39SwnTGL+ghv4LQ0v5zuq/RPaA=";
+    hash = "sha256-jPveCDOWUP56nxAELvEsBoXlE+rvr1pZZyNRilXfgh8=";
   };
 
   # packages/pyright bundles ../pyright-internal, so both workspaces' deps are needed.
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_11;
     fetcherVersion = 5;
-    hash = "sha256-/81bd9hAeNQweWk8UOTDZHewbCT55Sa2GbYGYYvMR5c=";
+    hash = "sha256-7r+riYq2xagUKSFUbe/4vzQa6vQxHjfOCU4YYyXNE9g=";
   };
 
   strictDeps = true;
