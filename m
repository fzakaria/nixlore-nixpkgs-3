From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lis: 2.1.24 -> 2.1.27
Date: Thu, 03 Dec 2026 12:07:13 +0000
Message-ID: <597043.patch.960c19f22fd4@nixpkgs.nixlore.dev>
In-Reply-To: <597043@nixpkgs.nixlore.dev>
References: <597043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597043/commits/960c19f22fd4437a75d11ae62d8bdb39e8e23772
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203120713.WBvjkYYjGXzjRUcOGbBFpr-Jf3wXTjyUeK72pIc731c@z>

---
 pkgs/by-name/li/lis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lis/package.nix b/pkgs/by-name/li/lis/package.nix
index 16f1498b2c9d..ad53782b3871 100644
--- a/pkgs/by-name/li/lis/package.nix
+++ b/pkgs/by-name/li/lis/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lis";
-  version = "2.1.24";
+  version = "2.1.27";
 
   src = fetchzip {
     url = "https://www.ssisc.org/lis/dl/lis-${finalAttrs.version}.zip";
-    hash = "sha256-JFiMZjeov/4tbl2Gaiz2ibrP2jAdXicLdQ548wsgvkg=";
+    hash = "sha256-XGixZLUk6JwhsqQNIcP14dvDFTTTGuL/Er6u4iOtbmQ=";
   };
 
   enableParallelBuilding = true;
