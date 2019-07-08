From: "cdyson37" <charlie@charliedyson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/development/python-modules/pydot_ng/default.nix
Date: Mon, 08 Jul 2019 21:37:39 +0000
Message-ID: <64462.patch.7141b6c4b092@nixpkgs.nixlore.dev>
In-Reply-To: <64462@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462/commits/7141b6c4b09263cd2adb2fe2d3bd8a01336afcbe
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>
---
 pkgs/development/python-modules/pydot_ng/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pydot_ng/default.nix b/pkgs/development/python-modules/pydot_ng/default.nix
index fbb9fdf8caf8..735daa81186a 100644
--- a/pkgs/development/python-modules/pydot_ng/default.nix
+++ b/pkgs/development/python-modules/pydot_ng/default.nix
@@ -6,6 +6,7 @@
 , unittest2
 , pkgs
 , mock
+, substituteAll
 }:
 
 buildPythonPackage rec {
