From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weasis: 4.8.0 -> 4.8.2
Date: Tue, 24 Nov 2026 10:48:37 +0000
Message-ID: <592516.patch.76854fef2842@nixpkgs.nixlore.dev>
In-Reply-To: <592516@nixpkgs.nixlore.dev>
References: <592516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592516/commits/76854fef28420c90ec24f37cc842ac915e01da74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weasis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
index ec5a91452d7d..dc71449f61eb 100644
--- a/pkgs/by-name/we/weasis/package.nix
+++ b/pkgs/by-name/we/weasis/package.nix
@@ -32,12 +32,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "weasis";
-  version = "4.8.0";
+  version = "4.8.2";
 
   # Their build instructions indicate to use the packaging script
   src = fetchzip {
     url = "https://github.com/nroduit/Weasis/releases/download/v${finalAttrs.version}/weasis-native.zip";
-    hash = "sha256-qf+smG3LmfudNnMqCanLYGEDLAmpwVsAskbk2++8CLk=";
+    hash = "sha256-u0/yJxCtsO364QiuruNA3/KVVaUilIE8r2O/pDl+RYM=";
     stripRoot = false;
   };
 
