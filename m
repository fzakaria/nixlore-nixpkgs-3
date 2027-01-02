From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] y509: 1.19.0 -> 1.21.0
Date: Sat, 02 Jan 2027 08:01:48 +0000
Message-ID: <610481.patch.1136860cd658@nixpkgs.nixlore.dev>
In-Reply-To: <610481@nixpkgs.nixlore.dev>
References: <610481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610481/commits/1136860cd658b4c8ddc9066518edaa1417e34193
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/y5/y509/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/y5/y509/package.nix b/pkgs/by-name/y5/y509/package.nix
index 1d9b5386ef7e..fa2228536a68 100644
--- a/pkgs/by-name/y5/y509/package.nix
+++ b/pkgs/by-name/y5/y509/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "y509";
-  version = "1.19.0";
+  version = "1.21.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGo127Module (finalAttrs: {
     owner = "dyokto";
     repo = "y509";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oNIwMb4qBD5Cy2MKL3/6jm2HMMqmeibumY7NBJgQ5n8=";
+    hash = "sha256-NaaTrubVdIN93EVX/8dPY80Qij6jYK+vFiKQguCLV2Q=";
   };
 
-  vendorHash = "sha256-I1olXZCweGq/zqyQbPevWB646BKMmsKZvmE4NT7xbf8=";
+  vendorHash = "sha256-pJYgINDoCOt/ACDzKP9GHo2rV69Nhbq6CrvvcnDQC40=";
 
   subPackages = [ "cmd/y509" ];
 
