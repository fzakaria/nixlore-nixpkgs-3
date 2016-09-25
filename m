From: "Alexandre Px" <al@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] add name and modify url
Date: Sun, 25 Sep 2016 19:30:37 +0000
Message-ID: <18958.patch.6aff7362c97d@nixpkgs.nixlore.dev>
In-Reply-To: <18958@nixpkgs.nixlore.dev>
References: <18958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18958/commits/6aff7362c97d222a07f7df5084314cfe1ed63f8a
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c30cfbfeb13..2b14df071794 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6183,10 +6183,10 @@ in modules // {
   });
 
   editorconfig = buildPythonPackage rec {
-    name = "editorconfig";
+    name = "EditorConfig-0.12.0";
 
     src = pkgs.fetchurl {
-      url = "https://pypi.python.org/packages/89/b9/29a4d312d958d298cedf0019b60168dc680f79d7ca394664dd82cf4f66a3/EditorConfig-0.12.0.tar.gz";
+      url = "https://pypi.python.org/packages/89/b9/29a4d312d958d298cedf0019b60168dc680f79d7ca394664dd82cf4f66a3/${name}.tar.gz";
       sha256 = "1ah5hnrjw8r3pq586rh1w1ykqpb2dwzhhjc04d0n95fza1a3k9zd";
     };
 
