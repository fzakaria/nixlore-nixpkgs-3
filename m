From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xray: 26.11.9 -> 26.12.22
Date: Thu, 24 Dec 2026 10:33:44 +0000
Message-ID: <606845.patch.7ce4fc46e469@nixpkgs.nixlore.dev>
In-Reply-To: <606845@nixpkgs.nixlore.dev>
References: <606845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606845/commits/7ce4fc46e469bfd3cd43ebbbab36afa09f23da75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224103344.kV5O-Bl5OIa-oNqVA3Wm9FtlqPoHaBmp2VDPjdg7O30@z>

---
 pkgs/by-name/xr/xray/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xr/xray/package.nix b/pkgs/by-name/xr/xray/package.nix
index 5cee8bde090c..5686c7421a61 100644
--- a/pkgs/by-name/xr/xray/package.nix
+++ b/pkgs/by-name/xr/xray/package.nix
@@ -14,16 +14,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "xray";
-  version = "26.11.9";
+  version = "26.12.22";
 
   src = fetchFromGitHub {
     owner = "XTLS";
     repo = "Xray-core";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-1XxY2RnbDY2WrCPpsr/jfx1cFIxcBdx2IDGM3ow9MXc=";
+    hash = "sha256-DZK7cBugUGFqrIfB1aofmu4mFIwPKzeeuk5/K7wSbSo=";
   };
 
-  vendorHash = "sha256-67Z5i14wwGBVTiUKzijNUctbNK93n/dpKFpwJZG8ysw=";
+  vendorHash = "sha256-bYugtT6FkESV0vXb0kb+KGvDnSTdAMpmWQMM6mAw9DU=";
 
   patches = [
     ./use-system-certs.patch
