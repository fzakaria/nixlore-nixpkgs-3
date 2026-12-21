From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] qui: sort inputs
Date: Mon, 21 Dec 2026 23:17:43 +0000
Message-ID: <605759.patch.eb8664d6b44a@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/eb8664d6b44a7169ad7cacc30e1321b6d57a37ef
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231743.dd5DLXG6x1Dx6oJERxMQ2KiKVi7N0Y4t8A2IH5_eEUw@z>

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/qu/qui/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index e64dcee154c5..9007a7a68824 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -1,14 +1,14 @@
 {
-  lib,
   buildGoModule,
   fetchFromGitHub,
-  stdenvNoCC,
-  nixosTests,
+  fetchPnpmDeps,
+  lib,
   nix-update-script,
+  nixosTests,
   nodejs,
-  pnpm_11,
-  fetchPnpmDeps,
   pnpmConfigHook,
+  pnpm_11,
+  stdenvNoCC,
   versionCheckHook,
 }:
 buildGoModule (finalAttrs: {
