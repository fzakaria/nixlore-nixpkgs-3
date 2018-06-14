From: "Walter Franzini" <walter.franzini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riemann-tools: 0.2.6 -> 0.2.13 (package name only)
Date: Thu, 14 Jun 2018 20:06:18 +0000
Message-ID: <42040.patch.08a068ceb1ef@nixpkgs.nixlore.dev>
In-Reply-To: <42040@nixpkgs.nixlore.dev>
References: <42040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42040/commits/08a068ceb1ef2d587f0dbae58549dbc848e0a085
X-GitHub-Login: wfranzini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix the package name that a previous PR missed
---
 pkgs/tools/misc/riemann-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/riemann-tools/default.nix b/pkgs/tools/misc/riemann-tools/default.nix
index c518bc66984d..a20046deafc8 100644
--- a/pkgs/tools/misc/riemann-tools/default.nix
+++ b/pkgs/tools/misc/riemann-tools/default.nix
@@ -1,7 +1,7 @@
 { bundlerEnv }:
 
 bundlerEnv {
-  name = "riemann-tools-0.2.6";
+  name = "riemann-tools-0.2.13";
   gemfile = ./Gemfile;
   lockfile = ./Gemfile.lock;
   gemset = ./gemset.nix;
