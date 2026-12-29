From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnsutils: 0.1.1 -> 0.1.2
Date: Tue, 29 Dec 2026 01:10:26 +0000
Message-ID: <608759.patch.8e8d3fa049eb@nixpkgs.nixlore.dev>
In-Reply-To: <608759@nixpkgs.nixlore.dev>
References: <608759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608759/commits/8e8d3fa049eb0994929c0defce24d93d15e6a418
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnsutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnsutils/package.nix b/pkgs/by-name/li/libnsutils/package.nix
index 919998f82079..b1f0b490f7ba 100644
--- a/pkgs/by-name/li/libnsutils/package.nix
+++ b/pkgs/by-name/li/libnsutils/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnsutils";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchurl {
     url = "https://download.netsurf-browser.org/libs/releases/libnsutils-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-VpS0Um5FjtAAQTzmAnWJy+EKJXp+zwZaAUIdxymd6pI=";
+    hash = "sha256-whSk92libEX0V2fliTVI2tgT/w0GqOJ0fBKVFFeTJ+o=";
   };
 
   nativeBuildInputs = [ pkg-config ];
