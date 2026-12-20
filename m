From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etcd_3_7: 3.7.4 -> 3.7.5
Date: Sun, 20 Dec 2026 12:24:29 +0000
Message-ID: <605048.patch.a9fa96e6457e@nixpkgs.nixlore.dev>
In-Reply-To: <605048@nixpkgs.nixlore.dev>
References: <605048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605048/commits/a9fa96e6457e7687ecb60066099d1bc995e9b574
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a9bf330a1aef17fd32051ed42aa6e3b1ef3ff14)
---
 pkgs/by-name/et/etcd_3_7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/etcd_3_7/package.nix b/pkgs/by-name/et/etcd_3_7/package.nix
index d10608b8cb39..fadaf6a58866 100644
--- a/pkgs/by-name/et/etcd_3_7/package.nix
+++ b/pkgs/by-name/et/etcd_3_7/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "etcd";
-  version = "3.7.4";
+  version = "3.7.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,12 +21,12 @@ buildGoModule (finalAttrs: {
     owner = "etcd-io";
     repo = "etcd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cml5WxaPa9zh1h26hD0o48rKIWdf/TuUKPCT0SboEGc=";
+    hash = "sha256-it7ofBFoGFjx6bfcUQgHYGnnfrW4rLZlSWdrue4+Ags=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
 
-  vendorHash = "sha256-g1/iv+/KjG7LDcJJ5Nwhn9AJdtDzgZhWCl7n22Uk8Ts=";
+  vendorHash = "sha256-pW5bRi3h/yp+PfJxljBcjFbLNGahrQA2LPGUOXdzZAA=";
 
   overrideModAttrs = _: {
     buildPhase = ''
