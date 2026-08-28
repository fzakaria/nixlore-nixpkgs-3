From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] tether: 0.3.10 -> 0.3.12
Date: Fri, 28 Aug 2026 20:54:43 +0000
Message-ID: <557507.patch.3be2535f9478@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/3be2535f9478dd90d92706f22b8f1fbd28bf63fe
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205443.KQ1xOfPB_L3hD39-CCCyEsBUCWmEIjHZS-BtEH4Fr20@z>

---
 pkgs/by-name/te/tether/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tether/package.nix b/pkgs/by-name/te/tether/package.nix
index 869ce0a7a6ae..859d107cad2b 100644
--- a/pkgs/by-name/te/tether/package.nix
+++ b/pkgs/by-name/te/tether/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tether";
-  version = "0.3.10";
+  version = "0.3.12";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "zackb";
     repo = "tether";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/pqIH/6jTvZp5d+7uGzPGmVKDlpxgR9t7Lh6P40v5WI=";
+    hash = "sha256-D1gmOfVS0NDNDn0G/aAVfqdzXHSEeh1dzhtwSMgLbE0=";
   };
 
   postPatch = ''
