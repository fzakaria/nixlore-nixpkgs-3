From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gungnir: 1.4.0 -> 1.5.0
Date: Sat, 02 Jan 2027 01:43:25 +0000
Message-ID: <610393.patch.ec5d5a4d40df@nixpkgs.nixlore.dev>
In-Reply-To: <610393@nixpkgs.nixlore.dev>
References: <610393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610393/commits/ec5d5a4d40df32cef0220430b9faf784be53de8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gungnir/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gu/gungnir/package.nix b/pkgs/by-name/gu/gungnir/package.nix
index ef100808ec8c..d32c0faba2c7 100644
--- a/pkgs/by-name/gu/gungnir/package.nix
+++ b/pkgs/by-name/gu/gungnir/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gungnir";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "g0ldencybersec";
     repo = "gungnir";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rmv/EmG8tsno8GVPY079zS9UZ8UE/uxbtO+D/Co/eWs=";
+    hash = "sha256-Mfi+9Ms6zCbeYd8lJTtp1WXEH225QD4TrbHk4s2Li/I=";
   };
 
-  vendorHash = "sha256-1JAGkrzW2RzGK47Y/YMbXclJqCkbGK8XJEimbg8ETL8=";
+  vendorHash = "sha256-mrNYLR/KUyyLTfU7Q8+hbTRgvVLiooBHlwax2Z5Kz+A=";
 
   ldflags = [
     "-s"
