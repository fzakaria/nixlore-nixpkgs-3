From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-glob: 10.3.3 -> 15.0.5
Date: Thu, 12 Nov 2026 14:04:57 +0000
Message-ID: <587207.patch.f292c332dcae@nixpkgs.nixlore.dev>
In-Reply-To: <587207@nixpkgs.nixlore.dev>
References: <587207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587207/commits/f292c332dcaecd46e6fffdfaf7a0c3f74da7479e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/node-glob/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-glob/package.nix b/pkgs/by-name/no/node-glob/package.nix
index fb26994e1aff..dfacadcafb2d 100644
--- a/pkgs/by-name/no/node-glob/package.nix
+++ b/pkgs/by-name/no/node-glob/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "glob";
-  version = "10.3.3";
+  version = "15.0.5";
 
   src = fetchFromGitHub {
     owner = "isaacs";
     repo = "node-glob";
     rev = "v${version}";
-    hash = "sha256-oLlNhQOnu/hlKjNWa5vjqslz1EarZJOpUEXUB+vGQvc=";
+    hash = "sha256-xp0DUwLlkds9Op1xXfDajjnY/xREOrbJlgg2eIEy4yQ=";
   };
 
-  npmDepsHash = "sha256-78oODw+CBCk5JRJbDqLqVmzTVImP7Z7o6jRIimDxZDQ=";
+  npmDepsHash = "sha256-0PZGmltBkV3UFg6Q3NSiDY6GNq7c+96kY0Vm/1WWAC0=";
 
   dontNpmBuild = true;
 
