From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clever-tools: 5.6.0 -> 5.8.0
Date: Sun, 20 Dec 2026 21:13:38 +0000
Message-ID: <605215.patch.3be5622c5566@nixpkgs.nixlore.dev>
In-Reply-To: <605215@nixpkgs.nixlore.dev>
References: <605215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605215/commits/3be5622c55665b69804d8e69660bba05e241bba6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clever-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
index c2c669170a65..3fe28b50d524 100644
--- a/pkgs/by-name/cl/clever-tools/package.nix
+++ b/pkgs/by-name/cl/clever-tools/package.nix
@@ -11,7 +11,7 @@
 buildNpmPackage rec {
   pname = "clever-tools";
 
-  version = "5.6.0";
+  version = "5.8.0";
 
   nodejs = nodejs_24;
 
@@ -19,10 +19,10 @@ buildNpmPackage rec {
     owner = "CleverCloud";
     repo = "clever-tools";
     rev = version;
-    hash = "sha256-JMoGhH+0Ozi0Y/I2IS6P506pVFbRmx9XFtpQDJmSozU=";
+    hash = "sha256-FvSQ+dTtt0NLCZCFKs1KoPyVG+9EsjHxnLQ1YBRbTj4=";
   };
 
-  npmDepsHash = "sha256-XsvEcXnV8ErMWizKlObAtbNfcJ/XGra9U0tU3qisF28=";
+  npmDepsHash = "sha256-YD6x0zpSuLi24t3rGnAVXVLMwf45acfbH/OjfEhFHUY=";
 
   nativeBuildInputs = [
     installShellFiles
