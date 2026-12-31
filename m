From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juju: 4.0.17 -> 4.1.0
Date: Thu, 31 Dec 2026 02:36:20 +0000
Message-ID: <609685.patch.f877c9c2bc74@nixpkgs.nixlore.dev>
In-Reply-To: <609685@nixpkgs.nixlore.dev>
References: <609685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609685/commits/f877c9c2bc7458e0e1df512fb387ce630f395014
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/juju/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/juju/package.nix b/pkgs/by-name/ju/juju/package.nix
index 2f36479dd179..3fb2d6580ff1 100644
--- a/pkgs/by-name/ju/juju/package.nix
+++ b/pkgs/by-name/ju/juju/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "juju";
-  version = "4.0.17";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "juju";
     repo = "juju";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-D1NoAnuldtLccByBbyp69uxWWy+8ggvphJJ9msbLKb0=";
+    hash = "sha256-ykmblVlT4Ujd0vfdqDhYu2NqcU3JnpSptAfPEevIlA0=";
   };
 
-  vendorHash = "sha256-xMmuzFEgujiWOOnVrJmj9k/VUG/Oobbe8gNrPrdqCK4=";
+  vendorHash = "sha256-QFG/bJaxEfR5q+yMg4V9whfVwP0JCgo2rpQMdWai5Uk=";
 
   subPackages = [
     "cmd/juju"
