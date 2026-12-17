From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: 4.0.0 -> 4.0.1
Date: Thu, 17 Dec 2026 03:39:47 +0000
Message-ID: <603498.patch.215eded65407@nixpkgs.nixlore.dev>
In-Reply-To: <603498@nixpkgs.nixlore.dev>
References: <603498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603498/commits/215eded65407237d67c3679894adfec78e4f86eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvswitch/ovs/blob/branch-4.0/NEWS

(cherry picked from commit b89dc8940c354dbd16f201d4792f2c3ceb6163bb)
---
 pkgs/by-name/op/openvswitch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 29ed0b5e82c7..cc97f2fd60ff 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -32,13 +32,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = if withDPDK then "openvswitch-dpdk" else "openvswitch";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "openvswitch";
     repo = "ovs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+WjpNJkM3AztBY1gPO6RdujGi86GDTjskJyDK16/9Dc=";
+    hash = "sha256-KK6NlDPu03JDCJo0UlKYzJ4tDLC7jTlGItnjZhMvSoA=";
   };
 
   outputs = [
