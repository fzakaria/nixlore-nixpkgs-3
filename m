From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] xwininfo: 1.1.6 -> 1.1.7
Date: Thu, 24 Dec 2026 09:06:01 +0000
Message-ID: <606823.patch.62481440836f@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/62481440836f3ba8883e3e449fee451ff452952d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090601.6OKVaFyb2VHrabYf0wDFSeoXQfKCLqMhGuUccW2Dnzw@z>

---
 pkgs/by-name/xw/xwininfo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xw/xwininfo/package.nix b/pkgs/by-name/xw/xwininfo/package.nix
index f34aee5c7b17..c8be11437069 100644
--- a/pkgs/by-name/xw/xwininfo/package.nix
+++ b/pkgs/by-name/xw/xwininfo/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xwininfo";
-  version = "1.1.6";
+  version = "1.1.7";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xwininfo-${finalAttrs.version}.tar.xz";
-    hash = "sha256-NRiJfBdEjfm6ma1tm7HKDxe8DtfA/WEoGzTO7SmpJT8=";
+    hash = "sha256-vuFNWUzIbMWarhAVwbRSpxv2DDBBMeJxbKHPDfcztKw=";
   };
 
   strictDeps = true;
