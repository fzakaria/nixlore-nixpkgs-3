From: "Scott W. Dunlop" <swdunlop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnatsd: 1.2.0 -> 1.4.0
Date: Thu, 17 Jan 2019 01:03:44 +0000
Message-ID: <54135.patch.b7f1cf88331a@nixpkgs.nixlore.dev>
In-Reply-To: <54135@nixpkgs.nixlore.dev>
References: <54135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54135/commits/b7f1cf88331aa65f094b7ba91b1e7c34c1747172
X-GitHub-Login: swdunlop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gnatsd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/gnatsd/default.nix b/pkgs/servers/gnatsd/default.nix
index 81ea4056e091..e8e08271b3bc 100644
--- a/pkgs/servers/gnatsd/default.nix
+++ b/pkgs/servers/gnatsd/default.nix
@@ -4,7 +4,7 @@ with lib;
 
 buildGoPackage rec {
   name = "gnatsd-${version}";
-  version = "1.2.0";
+  version = "1.4.0";
   rev = "v${version}";
 
   goPackagePath = "github.com/nats-io/gnatsd";
@@ -13,7 +13,7 @@ buildGoPackage rec {
     inherit rev;
     owner = "nats-io";
     repo = "gnatsd";
-    sha256 = "186xywzdrmvlhlh9wgjs71rqvgab8vinlr3gkzkknny82nv7hcjw";
+    sha256 = "0wxdvaxl273kd3wcas634hx1wx5piljgbfr6vhf669b1frkgrh2b";
   };
 
   meta = {
