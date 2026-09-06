From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nct6687d: 0-unstable-2026-08-15 -> 0-unstable-2026-12-22
Date: Sun, 06 Sep 2026 22:00:04 +0000
Message-ID: <560699.patch.72eb50c01614@nixpkgs.nixlore.dev>
In-Reply-To: <560699@nixpkgs.nixlore.dev>
References: <560699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560699/commits/72eb50c01614404574bf9c7955487c38142d96cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nct6687d/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nct6687d/default.nix b/pkgs/os-specific/linux/nct6687d/default.nix
index f34fb24c82ea..e90b563bd5b3 100644
--- a/pkgs/os-specific/linux/nct6687d/default.nix
+++ b/pkgs/os-specific/linux/nct6687d/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "nct6687d";
-  version = "0-unstable-2026-08-15";
+  version = "0-unstable-2026-12-22";
 
   src = fetchFromGitHub {
     owner = "Fred78290";
     repo = "nct6687d";
-    rev = "4864fd681346119cf17417f82934a8ce05d88ff6";
-    hash = "sha256-NFoJTDAsSzamZVrx7Tqojb2OBCC73MNc5xugvkonR7w=";
+    rev = "de1cd51a66d31cf1030208aa62de6837121fe498";
+    hash = "sha256-M85BeRlaWx99uQ6P1TLUwPpKj+r25V/sTer8KeSQCX4=";
   };
 
   setSourceRoot = ''
