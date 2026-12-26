From: "zspher" <66728045+zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vue-language-server: remove pnpm_11_27_0 pin
Date: Sat, 26 Dec 2026 00:31:38 +0000
Message-ID: <607459.patch.f63203ccc11d@nixpkgs.nixlore.dev>
In-Reply-To: <607459@nixpkgs.nixlore.dev>
References: <607459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607459/commits/f63203ccc11d6c348b1c136fed550cc6e3fe0bc0
X-GitHub-Login: zspher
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
