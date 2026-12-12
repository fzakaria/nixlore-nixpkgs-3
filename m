From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] omnictl: 1.14.1 -> 1.14.2
Date: Sat, 12 Dec 2026 15:19:26 +0000
Message-ID: <601400.patch.dc847ae6df13@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/dc847ae6df13b02bfa79872f1162279d9232c706
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnictl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omnictl/package.nix b/pkgs/by-name/om/omnictl/package.nix
index 125ae3691636..7a1ad69d2cad 100644
--- a/pkgs/by-name/om/omnictl/package.nix
+++ b/pkgs/by-name/om/omnictl/package.nix
@@ -8,16 +8,16 @@
 
 buildGo127Module rec {
   pname = "omnictl";
-  version = "1.14.1";
+  version = "1.14.2";
 
   src = fetchFromGitHub {
     owner = "siderolabs";
     repo = "omni";
     rev = "v${version}";
-    hash = "sha256-VujlbmaH6jb3YzrD6jPDOxgWRj4Bl82t0eoEdRpMQ4w=";
+    hash = "sha256-yiTiJufsZpohowJ2yMyIRK3dHPpYXUuYAl42zbH+tPI=";
   };
 
-  vendorHash = "sha256-8bNNbH2+R4gbrFIXrnEFCw4IrF1LONoh6pkBaFNynmU=";
+  vendorHash = "sha256-itb71Wygd+iRODSkMadN+3HznufnivRyMx79TPXZYSI=";
 
   ldflags = [
     "-s"
