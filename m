From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enchant: 2.6.9 -> 2.8.23
Date: Wed, 29 May 2024 12:35:32 +0000
Message-ID: <315615.patch.2a76fab99579@nixpkgs.nixlore.dev>
In-Reply-To: <315615@nixpkgs.nixlore.dev>
References: <315615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315615/commits/2a76fab99579fe62b99fbf658a3fc267d4a227f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enchant_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/enchant_2/package.nix b/pkgs/by-name/en/enchant_2/package.nix
index eb682080aab5..7aee1483861d 100644
--- a/pkgs/by-name/en/enchant_2/package.nix
+++ b/pkgs/by-name/en/enchant_2/package.nix
@@ -25,7 +25,7 @@ assert withAppleSpell -> stdenv.hostPlatform.isDarwin;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "enchant";
-  version = "2.6.9";
+  version = "2.8.23";
 
   outputs = [
     "out"
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/rrthomas/enchant/releases/download/v${finalAttrs.version}/enchant-${finalAttrs.version}.tar.gz";
-    hash = "sha256-2aWhDcmzikOzoPoix27W67fgnrU1r/YpVK/NvUDv/2s=";
+    hash = "sha256-qppJR9DrozVCSsjqhxDCM91y3gxMi86uxZ3ioSOJ5/w=";
   };
 
   strictDeps = true;
