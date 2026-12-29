From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnspsl: 0.1.7 -> 0.1.8
Date: Tue, 29 Dec 2026 00:57:11 +0000
Message-ID: <608756.patch.240a13e0d03e@nixpkgs.nixlore.dev>
In-Reply-To: <608756@nixpkgs.nixlore.dev>
References: <608756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608756/commits/240a13e0d03eab325a7cf89694dde05eb3165b82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnspsl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnspsl/package.nix b/pkgs/by-name/li/libnspsl/package.nix
index 31e30b283a5b..f2bf1a71459e 100644
--- a/pkgs/by-name/li/libnspsl/package.nix
+++ b/pkgs/by-name/li/libnspsl/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnspsl";
-  version = "0.1.7";
+  version = "0.1.8";
 
   src = fetchurl {
     url = "https://download.netsurf-browser.org/libs/releases/libnspsl-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-NoTOwy9VXa7UMZk+C/bL2TdPbJCERiN+CJ8LYdaUrIA=";
+    hash = "sha256-td7qzjfbHab1I/k8q0FKPsn1WM36ZbEqzsVc+lZ1KtA=";
   };
 
   postPatch = ''
