From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwproton-bin: dwproton-11.0-18 -> dwproton-11.0-19
Date: Thu, 17 Dec 2026 10:45:57 +0000
Message-ID: <603634.patch.2b0d1fbb72f4@nixpkgs.nixlore.dev>
In-Reply-To: <603634@nixpkgs.nixlore.dev>
References: <603634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603634/commits/2b0d1fbb72f4ae233fee6d195ae8ad6cfc5550ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwproton-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dw/dwproton-bin/package.nix b/pkgs/by-name/dw/dwproton-bin/package.nix
index 70d02f090117..1b33b2a5be67 100644
--- a/pkgs/by-name/dw/dwproton-bin/package.nix
+++ b/pkgs/by-name/dw/dwproton-bin/package.nix
@@ -8,14 +8,14 @@ mkProtonBinDerivation (finalAttrs: {
   steamDisplayName = "dwproton";
 
   pname = "dwproton-bin";
-  version = "dwproton-11.0-18";
+  version = "dwproton-11.0-19";
 
   variants = {
     "x86_64-linux" = {
       toolName = "${finalAttrs.version}-x86_64";
       src = fetchzip {
         url = "https://dawn.wine/dawn-winery/dwproton/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.xz";
-        hash = "sha256-F0bNb4rRJmJv3xTrau7/u5zJhzJ2OTotkyBkprQSfng=";
+        hash = "sha256-Da0T4XXmWgrLhgWe/UjRKvFErZShz0nImnM8KHjXGi0=";
       };
     };
   };
