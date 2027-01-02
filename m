From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/appimage: switch from curlWithGnuTls to curl
Date: Sat, 02 Jan 2027 13:25:20 +0000
Message-ID: <610558.patch.660e447445db@nixpkgs.nixlore.dev>
In-Reply-To: <610558@nixpkgs.nixlore.dev>
References: <610558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610558/commits/660e447445db0021272db01f3216932b22980fa2
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 2b6f06349414..e51df97c04b7 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -166,7 +166,7 @@ rec {
         libsm
         libice
         freetype
-        curlWithGnuTls
+        curl
         nspr
         nss
         fontconfig
