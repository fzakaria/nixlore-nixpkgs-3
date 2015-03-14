From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lighttable: rename package LightTable to lighttable
Date: Sat, 14 Mar 2015 18:41:50 +0000
Message-ID: <6811.patch.79e9ca33c819@nixpkgs.nixlore.dev>
In-Reply-To: <6811@nixpkgs.nixlore.dev>
References: <6811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6811/commits/79e9ca33c819e16b92db4887526ce725fcf24843
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/lighttable/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/lighttable/default.nix b/pkgs/applications/editors/lighttable/default.nix
index d0ef3198a369..d4fa56898c36 100644
--- a/pkgs/applications/editors/lighttable/default.nix
+++ b/pkgs/applications/editors/lighttable/default.nix
@@ -14,7 +14,7 @@ in
 assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
 
 stdenv.mkDerivation rec {
-  name = "LightTable-${version}";
+  name = "lighttable-${version}";
   version = "0.7.2";
 
   src = 
