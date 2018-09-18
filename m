From: "Adam Finn Tulinius" <mail@adamtulinius.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OVMF: update homepage
Date: Tue, 18 Sep 2018 11:21:00 +0000
Message-ID: <46825.patch.8b8474b1b55f@nixpkgs.nixlore.dev>
In-Reply-To: <46825@nixpkgs.nixlore.dev>
References: <46825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46825/commits/8b8474b1b55fa8d40c18f483e087ca18061c2203
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tianocore was apparently moved from SourceForge to GitHub.
---
 pkgs/applications/virtualization/OVMF/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index ee4ea4346e4a..c858f4c4d6d3 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation (edk2.setup projectDscPath {
 
   meta = {
     description = "Sample UEFI firmware for QEMU and KVM";
-    homepage = https://sourceforge.net/apps/mediawiki/tianocore/index.php?title=OVMF;
+    homepage = https://github.com/tianocore/tianocore.github.io/wiki/OVMF;
     license = stdenv.lib.licenses.bsd2;
     platforms = ["x86_64-linux" "i686-linux" "aarch64-linux"];
   };
