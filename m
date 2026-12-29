From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parsify: 2.0.1 -> 2.1.0
Date: Tue, 29 Dec 2026 08:24:59 +0000
Message-ID: <608842.patch.277c9369fe11@nixpkgs.nixlore.dev>
In-Reply-To: <608842@nixpkgs.nixlore.dev>
References: <608842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608842/commits/277c9369fe1145e8c4c03f59021482dc131fe2f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parsify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parsify/package.nix b/pkgs/by-name/pa/parsify/package.nix
index 5a9feca64cd9..c82c7d4571b1 100644
--- a/pkgs/by-name/pa/parsify/package.nix
+++ b/pkgs/by-name/pa/parsify/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "parsify";
-  version = "2.0.1";
+  version = "2.1.0";
 
   src = fetchurl {
     url = "https://github.com/parsify-dev/desktop/releases/download/v${finalAttrs.version}/Parsify-${finalAttrs.version}-linux-x86_64.AppImage";
-    hash = "sha256-ltWqRW+cBvuUJzhya62WsBY5zqIua9xhilxfd9gr24A=";
+    hash = "sha256-EzN8VDP649UL+KPAtSF+CNC1U9ha16hPTNxYna9GMns=";
   };
 
   extraInstallCommands = ''
