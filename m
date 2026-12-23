From: "Nicholas Malcolm" <nicholas.malcolm@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory: 1.22.7 -> 1.22.8
Date: Wed, 23 Dec 2026 15:35:08 +0000
Message-ID: <606517.patch.5781ce09d0ce@nixpkgs.nixlore.dev>
In-Reply-To: <606517@nixpkgs.nixlore.dev>
References: <606517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606517/commits/5781ce09d0ceb29167834e2bc838a98e7add0f98
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82a4540ad31f4d7c11296f7dcee83a630388e2e2)
---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index ee371fa11dcc..982d714a1c3b 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -28,11 +28,11 @@ assert waylandSupport -> libxkbcommon != null;
 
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
