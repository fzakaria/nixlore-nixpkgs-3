From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpraWithNvenc: 7.0 -> 7.0.3
Date: Sat, 12 Dec 2026 03:21:48 +0000
Message-ID: <601148.patch.33c65b788e39@nixpkgs.nixlore.dev>
In-Reply-To: <601148@nixpkgs.nixlore.dev>
References: <601148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601148/commits/33c65b788e39576063d379c4007ddfa569a74566
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index abc74d3cb0b6..48b9543b5574 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -105,14 +105,14 @@ let
 in
 effectiveBuildPythonApplication (finalAttrs: {
   pname = "xpra";
-  version = "7.0";
+  version = "7.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Xpra-org";
     repo = "xpra";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PAA5UqBW2opLULkF5K5z9k7of1QF3iDUsQfzB+iEMzw=";
+    hash = "sha256-rjyL9Ni0D2SG4/Qm9BhyTsCd0WFXCUrlwej/qhQAxGQ=";
   };
 
   patches = [
