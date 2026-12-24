From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin2: 2.4.1 -> 2.4.2
Date: Thu, 24 Dec 2026 14:03:59 +0000
Message-ID: <606932.patch.9a6a5c507e39@nixpkgs.nixlore.dev>
In-Reply-To: <606932@nixpkgs.nixlore.dev>
References: <606932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606932/commits/9a6a5c507e391d2efc68d4cd9a2d4f0e4d62e1e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/od/odin2/package.nix b/pkgs/by-name/od/odin2/package.nix
index a93802cd7eec..43baa235d6fc 100644
--- a/pkgs/by-name/od/odin2/package.nix
+++ b/pkgs/by-name/od/odin2/package.nix
@@ -23,14 +23,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "odin2";
-  version = "2.4.1";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "TheWaveWarden";
     repo = "odin2";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-j/rZvBNBTDo2vwESXbGIXR89PHOI1HK8hvzV7y6dJHI=";
+    hash = "sha256-ZstSrkQSeNVUrUXNN3vcBqAu7LTF7tdg10KLs/oaXmo=";
   };
 
   nativeBuildInputs = [
