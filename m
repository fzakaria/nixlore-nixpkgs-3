From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ergo: 6.0.8 -> 6.0.9
Date: Mon, 28 Dec 2026 07:23:08 +0000
Message-ID: <608372.patch.35a878afe632@nixpkgs.nixlore.dev>
In-Reply-To: <608372@nixpkgs.nixlore.dev>
References: <608372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608372/commits/35a878afe6320724b7d5e2581b04db9e12fb819e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ergo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/er/ergo/package.nix b/pkgs/by-name/er/ergo/package.nix
index ecd34163ab81..53f2e8138561 100644
--- a/pkgs/by-name/er/ergo/package.nix
+++ b/pkgs/by-name/er/ergo/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ergo";
-  version = "6.0.8";
+  version = "6.0.9";
 
   src = fetchurl {
     url = "https://github.com/ergoplatform/ergo/releases/download/v${finalAttrs.version}/ergo-${finalAttrs.version}.jar";
-    sha256 = "sha256-4SafPJscddKfHxve1yAQF5LbQRGHVwFhI94RNmg1M0Y=";
+    sha256 = "sha256-u8Cudtzw/uGSzfJtr0N7psb56xBU/uZXlVwgvrKk++Y=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
