From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundsource: 6.2.0 -> 6.3.1
Date: Tue, 15 Dec 2026 22:03:40 +0000
Message-ID: <602973.patch.1b4401bdde48@nixpkgs.nixlore.dev>
In-Reply-To: <602973@nixpkgs.nixlore.dev>
References: <602973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602973/commits/1b4401bdde482d5595be49f2ecea93de70839ad5
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundsource/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/soundsource/package.nix b/pkgs/by-name/so/soundsource/package.nix
index df4262c74508..9ffd34841d08 100644
--- a/pkgs/by-name/so/soundsource/package.nix
+++ b/pkgs/by-name/so/soundsource/package.nix
@@ -5,11 +5,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "soundsource";
-  version = "6.2.0";
+  version = "6.3.1";
 
   src = fetchzip {
-    url = "https://web.archive.org/web/20261112000126/https://cdn.rogueamoeba.com/soundsource/download/SoundSource.zip";
-    hash = "sha256-eHe1RFGpFS/6woXrxbGd+88j8fXY2hmdR/gjXj8MXrw=";
+    url = "https://web.archive.org/web/20261215220031/https://cdn.rogueamoeba.com/soundsource/download/SoundSource.zip";
+    hash = "sha256-kgwKfp4BqHRznOoSxhf8v1oodn8Npmnc95V5fCD4wvY=";
   };
 
   dontUnpack = true;
