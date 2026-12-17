From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrangel: 8.2.0 -> 8.4.0
Date: Thu, 17 Dec 2026 23:50:38 +0000
Message-ID: <604005.patch.84bf6105969f@nixpkgs.nixlore.dev>
In-Reply-To: <604005@nixpkgs.nixlore.dev>
References: <604005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604005/commits/84bf6105969fe23ada5648cab7affb62e8b9502b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdrangel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index c194347b43f5..066f3af990a1 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -48,13 +48,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdrangel";
-  version = "8.2.0";
+  version = "8.4.0";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "sdrangel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h4gn/uMQcwS1pn7F4o72H6OXGjh2BRu6c0+TM8+YhR8=";
+    hash = "sha256-Pt6aSK7xr0x5PVmYZbrWTufoHS5XnC44e04x4IybUf0=";
   };
 
   # FindAptDec sets AptDec_FOUND but plugins/channelrx checks APT_FOUND,
