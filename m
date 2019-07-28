From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.matrix-appservice-irc: Init
Date: Sun, 28 Jul 2019 16:35:29 +0000
Message-ID: <65508.patch.4e37bf86726b@nixpkgs.nixlore.dev>
In-Reply-To: <65508@nixpkgs.nixlore.dev>
References: <65508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65508/commits/4e37bf86726b8ef1d9b806afde3f1382af80d257
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know I didn't regenerate anything, but that leads to a lot of
conflicts if somebody with direct master access adds a package first.
---
 pkgs/development/node-packages/node-packages-v12.json | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages-v12.json b/pkgs/development/node-packages/node-packages-v12.json
index 3acee4158645..52a6b5f57c6a 100644
--- a/pkgs/development/node-packages/node-packages-v12.json
+++ b/pkgs/development/node-packages/node-packages-v12.json
@@ -1,6 +1,7 @@
 [
-  "nijs"
-, "coffee-script"
+  "coffee-script"
 , "grunt-cli"
+, "matrix-appservice-irc"
+, "nijs"
 , "node2nix"
 ]
