From: "Florian Engel" <floriaengel39@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lolcat: 99.9.11 -> 99.9.19
Date: Fri, 31 Aug 2018 15:19:51 +0000
Message-ID: <45873.patch.b44af5b25878@nixpkgs.nixlore.dev>
In-Reply-To: <45873@nixpkgs.nixlore.dev>
References: <45873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45873/commits/b44af5b258787f4024f7cda2239bc58271e5ccce
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lolcat/Gemfile.lock | 6 +++---
 pkgs/tools/misc/lolcat/gemset.nix   | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/lolcat/Gemfile.lock b/pkgs/tools/misc/lolcat/Gemfile.lock
index 3c4646ddf48f..58f62b64e718 100644
--- a/pkgs/tools/misc/lolcat/Gemfile.lock
+++ b/pkgs/tools/misc/lolcat/Gemfile.lock
@@ -1,13 +1,13 @@
 GEM
   remote: http://rubygems.org/
   specs:
-    lolcat (99.9.11)
+    lolcat (99.9.19)
       manpages (~> 0.6.1)
       paint (~> 2.0.0)
-      trollop (~> 2.1.2)
+      trollop (~> 2.1.3)
     manpages (0.6.1)
     paint (2.0.1)
-    trollop (2.1.2)
+    trollop (2.1.3)
 
 PLATFORMS
   ruby
diff --git a/pkgs/tools/misc/lolcat/gemset.nix b/pkgs/tools/misc/lolcat/gemset.nix
index 86069f7ecc0e..3e68f307530e 100644
--- a/pkgs/tools/misc/lolcat/gemset.nix
+++ b/pkgs/tools/misc/lolcat/gemset.nix
@@ -3,10 +3,10 @@
     dependencies = ["manpages" "paint" "trollop"];
     source = {
       remotes = ["http://rubygems.org"];
-      sha256 = "1z0j354sj2qm2srgz3i28s347fwylvv1j614806cr33zcd1j4mwp";
+      sha256 = "05zm92ad0ws9fklpz1xk94hy95argwana01c6rr2xbx2q4mcil9m";
       type = "gem";
     };
-    version = "99.9.11";
+    version = "99.9.19";
   };
   manpages = {
     source = {
@@ -27,9 +27,9 @@
   trollop = {
     source = {
       remotes = ["http://rubygems.org"];
-      sha256 = "0415y63df86sqj43c0l82and65ia5h64if7n0znkbrmi6y0jwhl8";
+      sha256 = "1rzx9rkacpq58dsvbbzs4cpybls1v1h36xskkfs5q2askpdr00wq";
       type = "gem";
     };
-    version = "2.1.2";
+    version = "2.1.3";
   };
 }
\ No newline at end of file
