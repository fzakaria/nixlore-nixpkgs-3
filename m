From: "zspher" <66728045+zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/52] vue-language-server: remove pnpm_11_27_0 pin
Date: Sun, 04 Oct 2026 18:44:05 +0000
Message-ID: <570239.patch.5fcc0c3ff474@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/5fcc0c3ff474c09284cdc39f88ac505b0119b0fe
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vue-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index 96547d96fe1c..bfb2e3778718 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11_27_0,
+  pnpm_11,
   nodejs-slim,
   nix-update-script,
   makeBinaryWrapper,
@@ -12,7 +12,7 @@
   vue-language-server,
 }:
 let
-  pnpm = pnpm_11_27_0;
+  pnpm = pnpm_11;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vue-language-server";
