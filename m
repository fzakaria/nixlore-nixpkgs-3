From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goeland: 0.30.1 -> 0.31.0
Date: Fri, 18 Dec 2026 21:04:27 +0000
Message-ID: <604402.patch.6007a0508256@nixpkgs.nixlore.dev>
In-Reply-To: <604402@nixpkgs.nixlore.dev>
References: <604402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604402/commits/6007a050825642d594241d97e815b5d86928179e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goeland/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goeland/package.nix b/pkgs/by-name/go/goeland/package.nix
index 3c275b7a793b..a9d4f89fcef3 100644
--- a/pkgs/by-name/go/goeland/package.nix
+++ b/pkgs/by-name/go/goeland/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "goeland";
-  version = "0.30.1";
+  version = "0.31.0";
 
   src = fetchFromGitHub {
     owner = "slurdge";
     repo = "goeland";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-AdG9oWWIG2rci9GIqOemvfKCnK63I8hVStS6W5c35Qk=";
+    sha256 = "sha256-ZIWXF9S/mEjZc+edopA5LjX2W2y57uJ/DOzw/lpYrIY=";
   };
 
-  vendorHash = "sha256-zd5rh2RRbsrheLcgJUf51Krm1UxvK/dWuce5e5R6LBE=";
+  vendorHash = "sha256-HLBwewkmsz3RH/CsGrQOw+6hZvbmzNmO2L97xQ2nLSI=";
 
   ldflags = [
     "-s"
