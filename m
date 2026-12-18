From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitkraken: remove unused libgnome-keyring
Date: Fri, 18 Dec 2026 08:53:51 +0000
Message-ID: <604105.patch.f5ff4710e715@nixpkgs.nixlore.dev>
In-Reply-To: <604105@nixpkgs.nixlore.dev>
References: <604105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604105/commits/f5ff4710e71527f480babc01fcf8de200cbbe19e
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitkraken/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index a82c11283b99..18d3977b9d53 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -39,7 +39,6 @@
   libxtst,
   libdrm,
   libgbm,
-  libgnome-keyring,
   libuuid,
   libxcb,
   libxkbcommon,
@@ -137,7 +136,6 @@ let
       libxfixes
       libxrender
       gtk3
-      libgnome-keyring
       openssl
       at-spi2-atk
       at-spi2-core
