From: "quinn" <6AA4FD@airmail.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] maintainers: enquote 6AA4FD
Date: Sun, 13 Jan 2019 00:39:37 +0000
Message-ID: <53861.patch.1ef75b0e4bb6@nixpkgs.nixlore.dev>
In-Reply-To: <53861@nixpkgs.nixlore.dev>
References: <53861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53861/commits/1ef75b0e4bb6751cf76bec181eab19c42cf117e2
X-GitHub-Login: 6AA4FD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                           | 2 +-
 pkgs/applications/networking/p2p/nicotineplus/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f59f910a1b91..98d75324efe8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23,7 +23,7 @@
     github = "1000101";
     name = "Jan Hrnko";
   };
-  6AA4FD = {
+  "6AA4FD" = {
     email = "6AA4FD@airmail.cc";
     github = "6AA4FD";
     name = "Quinn";
diff --git a/pkgs/applications/networking/p2p/nicotineplus/default.nix b/pkgs/applications/networking/p2p/nicotineplus/default.nix
index cb9a22ceea6b..3aba519c7158 100644
--- a/pkgs/applications/networking/p2p/nicotineplus/default.nix
+++ b/pkgs/applications/networking/p2p/nicotineplus/default.nix
@@ -15,7 +15,7 @@ python2Packages.buildPythonApplication rec {
     homepage = http://www.nicotine-plus.org/;
     downloadPage = https://github.com/Nicotine-Plus/nicotine-plus/releases;
     license = licenses.gpl3;
-    maintainers = with maintainers; [ 6AA4FD ];
+    maintainers = with maintainers; [ "6AA4FD" ];
     platforms = platforms.all;
     longDescription = ''
     Nicotine+ is an updated fork of the popular Nicotine client for Soulseek,
