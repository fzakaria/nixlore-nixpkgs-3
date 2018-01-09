From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] add unstable to name
Date: Tue, 09 Jan 2018 11:07:44 +0000
Message-ID: <33643.patch.98d689f4abaf@nixpkgs.nixlore.dev>
In-Reply-To: <33643@nixpkgs.nixlore.dev>
References: <33643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33643/commits/98d689f4abaf33682dd4e20704da9ecb038787c0
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/pcstat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/pcstat/default.nix b/pkgs/tools/system/pcstat/default.nix
index 14bfb9cc5ffa..cd3c815934f3 100644
--- a/pkgs/tools/system/pcstat/default.nix
+++ b/pkgs/tools/system/pcstat/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
-  name = "pcstat-${version}";
+  name = "pcstat-unstable-${version}";
   version = "2017-05-28";
 
   goPackagePath = "github.com/tobert/pcstat";
