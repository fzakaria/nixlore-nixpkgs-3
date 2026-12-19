From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omada-software-controller: 6.3.0.112 -> 6.4.0.53
Date: Sat, 19 Dec 2026 08:08:57 +0000
Message-ID: <604567.patch.019087d05f96@nixpkgs.nixlore.dev>
In-Reply-To: <604567@nixpkgs.nixlore.dev>
References: <604567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604567/commits/019087d05f96e4ddf0ebd4da8c172d852829ee1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omada-software-controller/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omada-software-controller/package.nix b/pkgs/by-name/om/omada-software-controller/package.nix
index 9d356d140090..74b0d0ee64c7 100644
--- a/pkgs/by-name/om/omada-software-controller/package.nix
+++ b/pkgs/by-name/om/omada-software-controller/package.nix
@@ -36,11 +36,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "omada-software-controller";
-  version = "6.3.0.112";
+  version = "6.4.0.53";
 
   src = fetchurl {
-    url = "https://static.tp-link.com/upload/software/2026/202611/20261125/Omada_Network_Application_v6.3.0.112_linux_x64_20261111091118.tar.gz";
-    hash = "sha256-OdaZL4Rq7zrV9oQrocrEXQcvsmErAOHoItoNi+YGpWw=";
+    url = "https://static.tp-link.com/upload/software/2026/202612/20261216/Omada_Network_Application_v6.4.0.53_linux_x64_20261212093455.tar.gz";
+    hash = "sha256-6D7kED0LrXgyerGf2i09Le5G/W70dh/MpzRSn18IUlk=";
   };
 
   __structuredAttrs = true;
