From: "Nick Novitski" <nick@expo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] yarn2nix: 1.0.0 -> 1.0.1
Date: Sat, 05 May 2018 00:13:01 +0000
Message-ID: <39992.patch.36580aedb9df@nixpkgs.nixlore.dev>
In-Reply-To: <39992@nixpkgs.nixlore.dev>
References: <39992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39992/commits/36580aedb9df3a83ceb417005e32caa943129525
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn2nix/package.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/yarn2nix/package.json b/pkgs/development/tools/yarn2nix/package.json
index 130eee67c560..ab8a9f56855c 100644
--- a/pkgs/development/tools/yarn2nix/package.json
+++ b/pkgs/development/tools/yarn2nix/package.json
@@ -1,6 +1,6 @@
 {
   "name": "yarn2nix",
-  "version": "1.0.0",
+  "version": "1.0.1",
   "description": "Convert packages.json and yarn.lock into a Nix expression that downloads all the dependencies",
   "main": "index.js",
   "repository": ".",
