From: "Nicholas Malcolm" <nicholas.malcolm@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory: 1.22.7 -> 1.22.8
Date: Sun, 27 Dec 2026 01:22:48 +0000
Message-ID: <607843.patch.d0dbe02e5751@nixpkgs.nixlore.dev>
In-Reply-To: <607843@nixpkgs.nixlore.dev>
References: <607843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607843/commits/d0dbe02e5751a31934fce3c0a037e3dacfb83045
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82a4540ad31f4d7c11296f7dcee83a630388e2e2)
---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 81f5358e683c..dabff5afb160 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -27,11 +27,11 @@ assert waylandSupport -> libxkbcommon != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vintagestory";
-  version = "1.22.7";
+  version = "1.22.8";
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${finalAttrs.version}.tar.gz";
-    hash = "sha256-SDzGgnpQwIxcQczQJixvEiPBBOVMpxNcRmBSeNifXeE=";
+    hash = "sha256-4yehpQ5ltdhdHH962NjdvogcnBuTTvCrJPoLXga1IDY=";
   };
 
   __structuredAttrs = true;
