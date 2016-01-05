From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove 7f
Date: Tue, 05 Jan 2016 02:05:44 +0000
Message-ID: <12151.patch.e67555b9dc40@nixpkgs.nixlore.dev>
In-Reply-To: <12151@nixpkgs.nixlore.dev>
References: <12151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12151/commits/e67555b9dc4056c9e21e08135e6a0b4106860ad2
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused nodejs to upgrade to nodejs-7f (the version checker thinks it is a version of nodejs.
---
 pkgs/top-level/node-packages.json | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
index d056a98bb86b..e67aecca6951 100644
--- a/pkgs/top-level/node-packages.json
+++ b/pkgs/top-level/node-packages.json
@@ -133,7 +133,6 @@
 , "node-xmpp-server"
 , "node-xmpp-serviceadmin"
 , "node-xmpp-joap"
-, "7f"
 , "jfs"
 , "cordova"
 , "sloc"
