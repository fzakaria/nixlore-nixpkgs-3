From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime-lua: 0-unstable-2026-12-14 -> 0-unstable-2026-12-28
Date: Tue, 29 Dec 2026 03:11:18 +0000
Message-ID: <608789.patch.efe97b60f405@nixpkgs.nixlore.dev>
In-Reply-To: <608789@nixpkgs.nixlore.dev>
References: <608789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608789/commits/efe97b60f4059a1cfc57293e3e1b963a29edee9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-lua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librime-lua/package.nix b/pkgs/by-name/li/librime-lua/package.nix
index b0f628219f6c..02f82199f2c3 100644
--- a/pkgs/by-name/li/librime-lua/package.nix
+++ b/pkgs/by-name/li/librime-lua/package.nix
@@ -11,13 +11,13 @@ in
 
 stdenvNoCC.mkDerivation {
   pname = "librime-lua";
-  version = "0-unstable-2026-12-14";
+  version = "0-unstable-2026-12-28";
 
   src = fetchFromGitHub {
     owner = "hchunhui";
     repo = "librime-lua";
-    rev = "e4f42df4b6fe12c448926cf6d0a46fe594d92d9f";
-    hash = "sha256-zqfD3Ns4w9wmPI3PXbSfR/EN2Ji2yowBKRXsz3gUdGc=";
+    rev = "7c9b57634391bf147cab8e7bf83faa38c4e522e7";
+    hash = "sha256-OY1XCWNjmrnzGS0CdKtBHmTb5slxmLAQbkzlAb4yFOA=";
   };
 
   propagatedBuildInputs = [ lua ];
