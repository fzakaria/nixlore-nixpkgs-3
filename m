From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lima-full: 2.3.0 -> 2.3.2
Date: Tue, 08 Dec 2026 00:07:59 +0000
Message-ID: <599019.patch.b4f121af2096@nixpkgs.nixlore.dev>
In-Reply-To: <599019@nixpkgs.nixlore.dev>
References: <599019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599019/commits/b4f121af2096781a6df8187e9d97ce904068bba8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lima/source.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lima/source.nix b/pkgs/by-name/li/lima/source.nix
index 3b96b7152a2e..9bcd23190a39 100644
--- a/pkgs/by-name/li/lima/source.nix
+++ b/pkgs/by-name/li/lima/source.nix
@@ -4,7 +4,7 @@
 }:
 
 let
-  version = "2.3.0";
+  version = "2.3.2";
 in
 {
   inherit version;
@@ -13,10 +13,10 @@ in
     owner = "lima-vm";
     repo = "lima";
     tag = "v${version}";
-    hash = "sha256-SZweWHyzBL1A0ouvNzGFyYYp465f1/4GT6lBNmIH9MM=";
+    hash = "sha256-FCNfKlZYmXJRaIKSLBW4Ts0Gyc3M6IpVcwqEkd9VWDQ=";
   };
 
-  vendorHash = "sha256-eDw0ouubM0EqKXq6977fx61kTT9P4zSmRBnmkpMQAXI=";
+  vendorHash = "sha256-jBjw8TXWft4xSbWvU37c51GP/x2cVpiMwR74G7R8rc0=";
 
   meta = {
     homepage = "https://github.com/lima-vm/lima";
