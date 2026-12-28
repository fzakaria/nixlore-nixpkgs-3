From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunar-client: 3.8.8 -> 3.8.12
Date: Mon, 28 Dec 2026 04:05:11 +0000
Message-ID: <608343.patch.2f26ae3827e7@nixpkgs.nixlore.dev>
In-Reply-To: <608343@nixpkgs.nixlore.dev>
References: <608343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608343/commits/2f26ae3827e7d53e5d38d8e9b6fc9024955413fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunar-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
index 8b7585ddfd21..aa1ec013d41a 100644
--- a/pkgs/by-name/lu/lunar-client/package.nix
+++ b/pkgs/by-name/lu/lunar-client/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "lunarclient";
-  version = "3.8.8";
+  version = "3.8.12";
 
   src = fetchurl {
-    url = "https://launcher-releases.lunarclientprod.com/master/6e18b5a4f4ebbd4c7ecff572f1700cedce1f248bcb157adce5ec49be9e081a23/Lunar%20Client-3.8.8-ow.AppImage";
-    hash = "sha512-oTPg9GzldinZS+LZaV4a2v7jvULvFoFI5k0e9s88SPnfzkids/VMTlqQPn13RTCvFrfTEKt9Lq6t5psk00W6WA==";
+    url = "https://launcher-releases.lunarclientprod.com/master/6e18b5a4f4ebbd4c7ecff572f1700cedce1f248bcb157adce5ec49be9e081a23/Lunar%20Client-3.8.12-ow.AppImage";
+    hash = "sha512-CW7tucml8clh6FmoZnpk0cA2IbsyMU82JcIsM6jAO/U9re6qiBQv42Hf1SgENQU0C3YgYO4PhowYYge1TtslAA==";
   };
 
   nativeBuildInputs = [ makeWrapper ];
