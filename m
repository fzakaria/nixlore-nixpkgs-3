From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-source-record: 0.4.8 -> 0.5.0
Date: Mon, 21 Dec 2026 17:36:54 +0000
Message-ID: <605624.patch.c43e01ffb62d@nixpkgs.nixlore.dev>
In-Reply-To: <605624@nixpkgs.nixlore.dev>
References: <605624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605624/commits/c43e01ffb62db8af3c60931a9259ac4a80b3556e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-source-record/package.nix                     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-record/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-record/package.nix
index 0900aec23aa1..a173812b7b13 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-record/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-record/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-source-record";
-  version = "0.4.8";
+  version = "0.5.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "exeldro";
     repo = "obs-source-record";
     tag = finalAttrs.version;
-    hash = "sha256-EykXa+7iVTnyCbT8rmadF3OP9Dmc1A4zxi4RukhuZ8s=";
+    hash = "sha256-Q4T0KYaCQiGQ37ApmlCJdW4I71RFf5tnoexrlhoW+0k=";
   };
 
   nativeBuildInputs = [ cmake ];
