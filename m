From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] fatou: 1.0.1 -> 1.0.2
Date: Fri, 01 Jan 2027 23:23:06 +0000
Message-ID: <610352.patch.f0eaebc9555e@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/f0eaebc9555eb11e1832e8099bd5a3a8b5afaf87
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatou/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fatou/package.nix b/pkgs/by-name/fa/fatou/package.nix
index ad1a511fcaca..5e8ac9a7378a 100644
--- a/pkgs/by-name/fa/fatou/package.nix
+++ b/pkgs/by-name/fa/fatou/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fatou";
-  version = "1.0.1";
+  version = "1.0.2";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "fatou";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LmaeWl0x4gTgHYh9R8CwvSsvXdaBcuaPWJUFd6FrmVE=";
+    hash = "sha256-6gWwAY6h/aoWj4+WakGOayDjfgS0rK32+8bOXOn8OoY=";
   };
 
-  cargoHash = "sha256-GqquKfEN29M9HctQotIHGcMKjb997lcIHohg9X7FAUs=";
+  cargoHash = "sha256-IdRy+bxhjjDdc9K+gB05e6teerLPudHSBS3L2px86t0=";
 
   nativeBuildInputs = [
     installShellFiles
