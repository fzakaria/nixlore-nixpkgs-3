From: "r0chd" <oskarrochowiak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libudev-nihil: 0.2.0 -> 0.3.0
Date: Wed, 23 Dec 2026 23:34:06 +0000
Message-ID: <606700.patch.23bc89f1bd9c@nixpkgs.nixlore.dev>
In-Reply-To: <606700@nixpkgs.nixlore.dev>
References: <606700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606700/commits/23bc89f1bd9c82864ed5de2e5868ebc34142910f
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libudev-nihil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libudev-nihil/package.nix b/pkgs/by-name/li/libudev-nihil/package.nix
index 6f1bb7c845ec..09ccc8955230 100644
--- a/pkgs/by-name/li/libudev-nihil/package.nix
+++ b/pkgs/by-name/li/libudev-nihil/package.nix
@@ -8,12 +8,12 @@
 stdenvNoCC.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   pname = "libudev-nihil";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromTangled {
     did = "did:plc:zs5aqbtp2n5ei2pbdqrq5ot6";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ILpR0qSBI/GQAzFbrsPBjxgYu3bEkUTuD7+w4j/bjTY=";
+    hash = "sha256-H2iYAY23IygfjfUWqDgAGE3wk4n02oUlPyy/cMRwjys=";
   };
 
   strictDeps = true;
