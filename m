From: "Nicholas Malcolm" <nicholas.malcolm@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory: 1.22.7 -> 1.22.8
Date: Mon, 21 Dec 2026 20:30:50 +0000
Message-ID: <605697.patch.82a4540ad31f@nixpkgs.nixlore.dev>
In-Reply-To: <605697@nixpkgs.nixlore.dev>
References: <605697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605697/commits/82a4540ad31f4d7c11296f7dcee83a630388e2e2
X-GitHub-Login: bubylou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
