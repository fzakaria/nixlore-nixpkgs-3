From: "cdyson37" <charlie@charliedyson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/development/python-modules/pydot_ng/0001-graphviz_path.patch
Date: Mon, 08 Jul 2019 21:37:36 +0000
Message-ID: <64462.patch.3c8fc7e68259@nixpkgs.nixlore.dev>
In-Reply-To: <64462@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462/commits/3c8fc7e6825969e19920a914c83ca4dfbca9c99d
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>
---
 .../python-modules/pydot_ng/0001-graphviz_path.patch            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydot_ng/0001-graphviz_path.patch b/pkgs/development/python-modules/pydot_ng/0001-graphviz_path.patch
index 7436c681333c..4ef542cfcc5c 100644
--- a/pkgs/development/python-modules/pydot_ng/0001-graphviz_path.patch
+++ b/pkgs/development/python-modules/pydot_ng/0001-graphviz_path.patch
@@ -122,7 +122,7 @@ index 70fc198..162d276 100644
 -        progs = __find_executables(path)
 -        if progs is not None:
 -            return progs
-+    progs = __find_executables(NIX_GRAPHVIZ_PATH)
++    progs = __find_executables(@graphviz@)
 +    if progs is not None:
 +        return progs
  
