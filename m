From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prime-server: 0.13.2 -> 0.14.1
Date: Fri, 18 Dec 2026 19:39:38 +0000
Message-ID: <604366.patch.b3641e553582@nixpkgs.nixlore.dev>
In-Reply-To: <604366@nixpkgs.nixlore.dev>
References: <604366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604366/commits/b3641e553582abf7b5f44d012485a5119ab35394
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prime-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prime-server/package.nix b/pkgs/by-name/pr/prime-server/package.nix
index 61f661c44e07..0a28665b0926 100644
--- a/pkgs/by-name/pr/prime-server/package.nix
+++ b/pkgs/by-name/pr/prime-server/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "prime-server";
-  version = "0.13.2";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "kevinkreiser";
     repo = "prime_server";
     tag = finalAttrs.version;
-    hash = "sha256-xceTw7vfnT/k/yT60/jrwXxPBV3hQrPz/3RMLXwkLms=";
+    hash = "sha256-GbqmEFLI+LHBpbkVDvYAl2PP/Nsb+mXZijzWwr3lDDk=";
     fetchSubmodules = true;
   };
 
