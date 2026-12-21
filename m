From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spellchecker-cli: 7.0.6 -> 7.0.7
Date: Mon, 21 Dec 2026 08:32:53 +0000
Message-ID: <605384.patch.b5dc7cabec4a@nixpkgs.nixlore.dev>
In-Reply-To: <605384@nixpkgs.nixlore.dev>
References: <605384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605384/commits/b5dc7cabec4a86ba69af8c267a69e318d11fb85b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spellchecker-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spellchecker-cli/package.nix b/pkgs/by-name/sp/spellchecker-cli/package.nix
index 4f9841d3f42d..563b6beb9d5c 100644
--- a/pkgs/by-name/sp/spellchecker-cli/package.nix
+++ b/pkgs/by-name/sp/spellchecker-cli/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "spellchecker-cli";
-  version = "7.0.6";
+  version = "7.0.7";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -20,12 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "tbroadley";
     repo = "spellchecker-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/kes+UOXmuwfDKkPQAMZ+06n+kCEkypysrjfcQyw1nA=";
+    hash = "sha256-iC9W7eQno0sGrN49tOt9/MsxJ04gGU6Ri+jJejjqcQc=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-Jv9+4rB9vql+juEz4MnjyY8xNyHOg735EZUvBnKCc6w=";
+    hash = "sha256-8ODAyW4NRoBk3JCb/ZEQ6MnfVqpoDnroXfwo4vbPeqA=";
   };
 
   nativeBuildInputs = [
