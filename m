From: =?utf-8?q?Micha=C3=ABl_Faille?= <michael@faille.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Kubernetes : 1.6 -> 1.7
Date: Fri, 16 Sep 2016 19:30:40 +0000
Message-ID: <18673.patch.b1b199cae429@nixpkgs.nixlore.dev>
In-Reply-To: <18673@nixpkgs.nixlore.dev>
References: <18673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18673/commits/b1b199cae4294f5c0a3690bd5d850774b623ab3e
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb2e5b8decf6..6748d2370b74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13771,7 +13771,7 @@ in
   ksuperkey = callPackage ../tools/X11/ksuperkey { };
 
   kubernetes = callPackage ../applications/networking/cluster/kubernetes {
-    go = go_1_6;
+    go = go_1_7;
   };
 
   lame = callPackage ../development/libraries/lame { };
