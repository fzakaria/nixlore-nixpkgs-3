From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] stylelint: 18.2.0 -> 18.3.0
Date: Fri, 01 Jan 2027 23:22:41 +0000
Message-ID: <610352.patch.b0e03bb1c14d@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/b0e03bb1c14dfb5f865bd4f237a2e7a4f2497444
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stylelint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stylelint/package.nix b/pkgs/by-name/st/stylelint/package.nix
index 2a4551253b61..fd1980596ed2 100644
--- a/pkgs/by-name/st/stylelint/package.nix
+++ b/pkgs/by-name/st/stylelint/package.nix
@@ -6,16 +6,16 @@
 }:
 buildNpmPackage rec {
   pname = "stylelint";
-  version = "18.2.0";
+  version = "18.3.0";
 
   src = fetchFromGitHub {
     owner = "stylelint";
     repo = "stylelint";
     tag = version;
-    hash = "sha256-iBMBWGjivq11kjYDSlk3mLFRXKCFyI093rU1j/52AqM=";
+    hash = "sha256-sYgFbY7/FQB7Z/vJxxPZlFcnza0DfF1W1CbtHMtOwr4=";
   };
 
-  npmDepsHash = "sha256-SOi9xA0hAElM0SEHEOlu14n16jITzWy9JCIgRA4fKwU=";
+  npmDepsHash = "sha256-JlXEOwRmKeud+QKe/ECdduyXwecfGBf3V6aO7v42xY0=";
 
   npmFlags = [ "--legacy-peer-deps" ];
 
