From: "Pradeep Chhetri" <pradeep.chhetri89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wuzz: 2017-02-05 -> 2017-02-09
Date: Thu, 09 Feb 2017 10:07:35 +0000
Message-ID: <22587.patch.133959434ec0@nixpkgs.nixlore.dev>
In-Reply-To: <22587@nixpkgs.nixlore.dev>
References: <22587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22587/commits/133959434ec081c1f3f5ad08c43f7f850fa3a215
X-GitHub-Login: pradeepchhetri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wuzz/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/wuzz/default.nix b/pkgs/tools/networking/wuzz/default.nix
index 7a6e72e0f124..87b962b9154e 100644
--- a/pkgs/tools/networking/wuzz/default.nix
+++ b/pkgs/tools/networking/wuzz/default.nix
@@ -2,15 +2,15 @@
 
 buildGoPackage rec {
   name = "wuzz-${version}";
-  version = "2017-02-05";
+  version = "2017-02-09";
 
   goPackagePath = "https://github.com/asciimoo/wuzz";
 
   src = fetchFromGitHub {
     owner = "asciimoo";
     repo = "wuzz";
-    rev = "45b6a64e667b3647216af68e06e253958b81b3c4";
-    sha256 = "0jjdyqh1jvfg1dg5fwwavcvkn8fkm1a44gyv35c1g5cd9gxwj8nw";
+    rev = "dd696dc6e014e08b6042a71dca600356eb3156c2";
+    sha256 = "0m7jcb6rk0cb3giz1cbfhy3h4nzjl6qrk2k6czhn9267688rznpx";
   };
 
   goDeps = ./deps.nix;
