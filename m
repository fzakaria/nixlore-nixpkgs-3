From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireguard: 20160708 -> unstable-2016-07-22
Date: Fri, 29 Jul 2016 10:37:16 +0000
Message-ID: <17362.patch.f64b0e4661fa@nixpkgs.nixlore.dev>
In-Reply-To: <17362@nixpkgs.nixlore.dev>
References: <17362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17362/commits/f64b0e4661fa5a433a6817b5a90545c1dd9d736d
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/wireguard/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
index 3e5f6ae74800..df94d17012e2 100644
--- a/pkgs/os-specific/linux/wireguard/default.nix
+++ b/pkgs/os-specific/linux/wireguard/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchgit, libmnl, kernel ? null }:
 
 let
-  name = "wireguard-${version}";
+  name = "wireguard-unstable-${version}";
 
-  version = "20160708";
+  version = "2016-07-22";
 
   src = fetchgit {
     url    = "https://git.zx2c4.com/WireGuard";
-    rev    = "dcc2583fe0618931e51aedaeeddde356d123acb2";
-    sha256 = "1ciyjpp8c3fv95y1cypk9qyqynp8cqyh2676afq2hd33110d37ni";
+    rev    = "8e8bf6f848c324603827c0e57f0856d5866ac32d";
+    sha256 = "11qrf9fxm6mkwjnjq7dgbisdric5w22cyfkqc6zx9fla2dz99mxk";
   };
 
   meta = with stdenv.lib; {
