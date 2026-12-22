From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mixing-station: 3.3.0 -> 3.3.1
Date: Tue, 22 Dec 2026 00:54:45 +0000
Message-ID: <605787.patch.1c213f1cf99d@nixpkgs.nixlore.dev>
In-Reply-To: <605787@nixpkgs.nixlore.dev>
References: <605787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605787/commits/1c213f1cf99de057c206695a18274ced916a89ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixing-station/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mixing-station/package.nix b/pkgs/by-name/mi/mixing-station/package.nix
index 9cc59adb9ba0..d5c829869c3c 100644
--- a/pkgs/by-name/mi/mixing-station/package.nix
+++ b/pkgs/by-name/mi/mixing-station/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mixing-station";
-  version = "3.3.0";
+  version = "3.3.1";
 
   src = fetchzip {
     url = "https://mixingstation.app/backend/api/web/download/archive/mixing-station-pc/update/${finalAttrs.version}";
     name = "mixing-station-pc-${finalAttrs.version}.zip";
     extension = "zip";
-    hash = "sha256-FsSPCrWSHTFT9X3vEtmE9zNasJVY3xEncSgU7Hza8IQ=";
+    hash = "sha256-ltx5JgMBmdBCBzNTrrBwMBQTTtlOKruA4/kU6g+PRQI=";
     stripRoot = false;
   };
 
