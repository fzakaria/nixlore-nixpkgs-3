From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dutctl: 1.0.0-alpha.4-unstable-2026-09-29 -> 1.0.0-beta.2-unstable-2026-12-14
Date: Sun, 11 Oct 2026 11:34:27 +0000
Message-ID: <572778.patch.693362e00972@nixpkgs.nixlore.dev>
In-Reply-To: <572778@nixpkgs.nixlore.dev>
References: <572778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572778/commits/693362e00972cb7c8b9e12308abb3b865b3375f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dutctl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/du/dutctl/package.nix b/pkgs/by-name/du/dutctl/package.nix
index 26f0227d9678..afd984a41210 100644
--- a/pkgs/by-name/du/dutctl/package.nix
+++ b/pkgs/by-name/du/dutctl/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dutctl";
-  version = "1.0.0-alpha.4-unstable-2026-09-29";
+  version = "1.0.0-beta.2-unstable-2026-12-14";
 
   src = fetchFromGitHub {
     owner = "BlindspotSoftware";
     repo = "dutctl";
-    rev = "f2d2aec5ad1f54b4380ab2b1d8c3aa4d270fd5d5";
-    hash = "sha256-SbPOoaH0qOJMYEX73RxQuY0vwnMiw2Aez2BN3Eb0kr8=";
+    rev = "2d144514eff1cff58d19c2197b28e89e533e596d";
+    hash = "sha256-xpwcc1TwONz37+BX9iZth9p+Ite7ZzK1Iwr7m0u4vZ8=";
   };
 
-  vendorHash = "sha256-trdOZfYUbw11/OT168WYyYGkwXkosSnL8h8z3tN9um0=";
+  vendorHash = "sha256-olOuxSFFAcGxsJRsRJM+WpclrAPDOmtz3f/Vo6ld5SM=";
 
   ldflags = [
     "-s"
