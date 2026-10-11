From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dutctl: 1.0.0-alpha.4-unstable-2026-09-29 -> 1.0.0-beta.2-unstable-2026-12-22
Date: Sun, 11 Oct 2026 11:34:27 +0000
Message-ID: <572778.patch.702f63a135b2@nixpkgs.nixlore.dev>
In-Reply-To: <572778@nixpkgs.nixlore.dev>
References: <572778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572778/commits/702f63a135b22e8956ceda87dcb396e09d136d0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dutctl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/du/dutctl/package.nix b/pkgs/by-name/du/dutctl/package.nix
index 26f0227d9678..2f83760544d5 100644
--- a/pkgs/by-name/du/dutctl/package.nix
+++ b/pkgs/by-name/du/dutctl/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dutctl";
-  version = "1.0.0-alpha.4-unstable-2026-09-29";
+  version = "1.0.0-beta.2-unstable-2026-12-22";
 
   src = fetchFromGitHub {
     owner = "BlindspotSoftware";
     repo = "dutctl";
-    rev = "f2d2aec5ad1f54b4380ab2b1d8c3aa4d270fd5d5";
-    hash = "sha256-SbPOoaH0qOJMYEX73RxQuY0vwnMiw2Aez2BN3Eb0kr8=";
+    rev = "a65053c049dd08a3c922051813df9dbaf6f93550";
+    hash = "sha256-55vyABABqrV1ffSdXGLmDq/xi3BvEWZZQw5vfWcjVMI=";
   };
 
-  vendorHash = "sha256-trdOZfYUbw11/OT168WYyYGkwXkosSnL8h8z3tN9um0=";
+  vendorHash = "sha256-bdBeB2nkyqkUSfkkLN1qugqRo+TGJ/NERHM0pa3Hcb0=";
 
   ldflags = [
     "-s"
