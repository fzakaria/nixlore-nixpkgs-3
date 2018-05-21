From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vagrant: 2.0.4 -> 2.1.1
Date: Mon, 21 May 2018 19:52:44 +0000
Message-ID: <40888.patch.110d3f5bd50c@nixpkgs.nixlore.dev>
In-Reply-To: <40888@nixpkgs.nixlore.dev>
References: <40888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40888/commits/110d3f5bd50c8601b54561c262c6d412219c5100
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vagrant/Gemfile      | 2 +-
 pkgs/development/tools/vagrant/Gemfile.lock | 6 +++---
 pkgs/development/tools/vagrant/gemset.nix   | 6 +++---
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/vagrant/Gemfile b/pkgs/development/tools/vagrant/Gemfile
index f25a77c9398c..0a3ad66cf4bb 100644
--- a/pkgs/development/tools/vagrant/Gemfile
+++ b/pkgs/development/tools/vagrant/Gemfile
@@ -1,2 +1,2 @@
 source "https://rubygems.org"
-gem 'vagrant', git: "https://github.com/hashicorp/vagrant.git", tag: "v2.0.4"
+gem 'vagrant', git: "https://github.com/hashicorp/vagrant.git", tag: "v2.1.1"
diff --git a/pkgs/development/tools/vagrant/Gemfile.lock b/pkgs/development/tools/vagrant/Gemfile.lock
index fd5cb8dbee9e..bc2b5919eef8 100644
--- a/pkgs/development/tools/vagrant/Gemfile.lock
+++ b/pkgs/development/tools/vagrant/Gemfile.lock
@@ -1,9 +1,9 @@
 GIT
   remote: https://github.com/hashicorp/vagrant.git
-  revision: 6a6805f284dff05207e359acdfb1ca8443b78751
-  tag: v2.0.4
+  revision: b95e42ad6f0b6c8a92adf1d6f43537492947567d
+  tag: v2.1.1
   specs:
-    vagrant (2.0.4)
+    vagrant (2.1.1)
       childprocess (~> 0.6.0)
       erubis (~> 2.7.0)
       hashicorp-checkpoint (~> 0.1.5)
diff --git a/pkgs/development/tools/vagrant/gemset.nix b/pkgs/development/tools/vagrant/gemset.nix
index 7a432d302172..515f9afc03b5 100644
--- a/pkgs/development/tools/vagrant/gemset.nix
+++ b/pkgs/development/tools/vagrant/gemset.nix
@@ -282,12 +282,12 @@
     dependencies = ["childprocess" "erubis" "hashicorp-checkpoint" "i18n" "listen" "log4r" "net-scp" "net-sftp" "net-ssh" "rb-kqueue" "rest-client" "ruby_dep" "wdm" "win32-file" "win32-file-security" "winrm" "winrm-elevated" "winrm-fs"];
     source = {
       fetchSubmodules = false;
-      rev = "6a6805f284dff05207e359acdfb1ca8443b78751";
-      sha256 = "07c7r4xk0md9hkbcnij0kp7acxz0li9ak1ah7lmh52j10gq4cjmw";
+      rev = "b95e42ad6f0b6c8a92adf1d6f43537492947567d";
+      sha256 = "0q07y38icp71cj5v3m7fibgrk8v8k5ik34v8wmrcpd75zd8sdyh1";
       type = "git";
       url = "https://github.com/hashicorp/vagrant.git";
     };
-    version = "2.0.4";
+    version = "2.1.1";
   };
   wdm = {
     source = {
