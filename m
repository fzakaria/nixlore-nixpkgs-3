From: "endian0A" <matthew.deren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Rake update. (NOT needed for MSF, as it will instal a gem for rake iteslf
Date: Mon, 30 May 2016 22:12:34 +0000
Message-ID: <15844.patch.de98ad0210bb@nixpkgs.nixlore.dev>
In-Reply-To: <15844@nixpkgs.nixlore.dev>
References: <15844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15844/commits/de98ad0210bbcfd24d831ea5df920a4fd4197549
X-GitHub-Login: endian0A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/rake/Gemfile.lock | 2 +-
 pkgs/development/tools/build-managers/rake/default.nix  | 2 +-
 pkgs/development/tools/build-managers/rake/gemset.nix   | 6 +++---
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/build-managers/rake/Gemfile.lock b/pkgs/development/tools/build-managers/rake/Gemfile.lock
index cbea90ab1a9a..f728c68cfc97 100644
--- a/pkgs/development/tools/build-managers/rake/Gemfile.lock
+++ b/pkgs/development/tools/build-managers/rake/Gemfile.lock
@@ -1,7 +1,7 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    rake (11.1.1)
+    rake (11.1.2)
 
 PLATFORMS
   ruby
diff --git a/pkgs/development/tools/build-managers/rake/default.nix b/pkgs/development/tools/build-managers/rake/default.nix
index 3cf85b5fcb51..e372011e852b 100644
--- a/pkgs/development/tools/build-managers/rake/default.nix
+++ b/pkgs/development/tools/build-managers/rake/default.nix
@@ -1,7 +1,7 @@
 { lib, bundlerEnv, ruby }:
 
 bundlerEnv {
-  name = "rake-11.1.1";
+  name = "rake-11.1.2";
 
   inherit ruby;
   gemfile = ./Gemfile;
diff --git a/pkgs/development/tools/build-managers/rake/gemset.nix b/pkgs/development/tools/build-managers/rake/gemset.nix
index efea7a79dbb1..367ac8e759db 100644
--- a/pkgs/development/tools/build-managers/rake/gemset.nix
+++ b/pkgs/development/tools/build-managers/rake/gemset.nix
@@ -1,9 +1,9 @@
 {
   "rake" = {
-    version = "11.1.1";
+    version = "11.1.2";
     source = {
       type = "gem";
-      sha256 = "0h8wcic2xh3lv7yvs05pqnfqb80jyl488f7136lgxmajb0s1rqhg";
+      sha256 = "0jfmy7kd543ldi3d4fg35a1w7q6jikpnzxqj4bzchfbn94cbabqz";
     };
   };
-}
\ No newline at end of file
+}
