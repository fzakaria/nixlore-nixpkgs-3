From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libparserutils: 0.2.5 -> 0.2.6
Date: Tue, 29 Dec 2026 01:41:30 +0000
Message-ID: <608771.patch.1f415c123d20@nixpkgs.nixlore.dev>
In-Reply-To: <608771@nixpkgs.nixlore.dev>
References: <608771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608771/commits/1f415c123d20b9dce149155b8c7bf8c9900b76a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libparserutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libparserutils/package.nix b/pkgs/by-name/li/libparserutils/package.nix
index 3ea276b9ffaa..02e9d6cb7b42 100644
--- a/pkgs/by-name/li/libparserutils/package.nix
+++ b/pkgs/by-name/li/libparserutils/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libparserutils";
-  version = "0.2.5";
+  version = "0.2.6";
 
   src = fetchurl {
     url = "https://download.netsurf-browser.org/libs/releases/libparserutils-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-MX7VxxjxeSe1chl0uuXeMsP9bQVdsTGtMbQxKgMu0Tk=";
+    hash = "sha256-iIKok+2cMw6cUPyVBrCs15wmHN4woKBg8mZDxVBeg9o=";
   };
 
   buildInputs = [
