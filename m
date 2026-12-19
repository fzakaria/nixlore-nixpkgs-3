From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chisel: 1.13.0 -> 1.13.1
Date: Sat, 19 Dec 2026 15:12:14 +0000
Message-ID: <604698.patch.0b3c2fdaa9bf@nixpkgs.nixlore.dev>
In-Reply-To: <604698@nixpkgs.nixlore.dev>
References: <604698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604698/commits/0b3c2fdaa9bf9eb39f37e70d50f27787e5198974
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chisel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chisel/package.nix b/pkgs/by-name/ch/chisel/package.nix
index ac26ee47f484..f0c59b957b06 100644
--- a/pkgs/by-name/ch/chisel/package.nix
+++ b/pkgs/by-name/ch/chisel/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "chisel";
-  version = "1.13.0";
+  version = "1.13.1";
 
   src = fetchFromGitHub {
     owner = "jpillora";
     repo = "chisel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w2078KF5vN0aSsm8i5zko42ZaN7zhF4I0gRrKi+PBXo=";
+    hash = "sha256-HieFovHldYUX6rMBtnR/D/tXml7gn993vDYZF74SbQU=";
   };
 
-  vendorHash = "sha256-TdUFhzpfMWfUq9eaoGQbnfkujF2YDGmRAkxqKpisA+8=";
+  vendorHash = "sha256-2dBVPNfi4YWM00tqrpWmDJ60v9JELrqtqTvZMuR4u+U=";
 
   ldflags = [
     "-s"
