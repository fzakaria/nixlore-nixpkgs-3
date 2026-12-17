From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vicinae: 0.31.0 -> 0.31.2
Date: Thu, 17 Dec 2026 17:53:26 +0000
Message-ID: <603863.patch.75e1fef04885@nixpkgs.nixlore.dev>
In-Reply-To: <603863@nixpkgs.nixlore.dev>
References: <603863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603863/commits/75e1fef048858e0d92b23bb7039f3305f819f638
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vicinae/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 407286c7f709..d77d6688597f 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -29,7 +29,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.31.0";
+  version = "0.31.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jHNaaLmInwosZzGK4J62c1xuKQOQX4VG7Qlz4iU7iX4=";
+    hash = "sha256-UXRHfW7u8B0guKSHSnLh1k+veXP5jfmI0mKd8jGmSsg=";
   };
 
   apiDeps = fetchNpmDeps {
