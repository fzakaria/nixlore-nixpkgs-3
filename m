From: "John Children" <john@infosum.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xxHash: 0.6.3.20171018 -> 0.6.4.20171222
Date: Wed, 18 Apr 2018 12:56:54 +0000
Message-ID: <39109.patch.f3cc6672c72d@nixpkgs.nixlore.dev>
In-Reply-To: <39109@nixpkgs.nixlore.dev>
References: <39109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39109/commits/f3cc6672c72dee8259446c8af9f0ca2160b7ac85
X-GitHub-Login: johnchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated version of xxHash features a library target that may be useful
for some packages.
---
 pkgs/development/libraries/xxHash/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
index d702500bf719..cbe32da64457 100644
--- a/pkgs/development/libraries/xxHash/default.nix
+++ b/pkgs/development/libraries/xxHash/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "xxHash-${version}";
-  version = "0.6.3.20171018";
+  version = "0.6.4.20171222";
 
   src = fetchFromGitHub {
-    sha256 = "0061ivxpx0p24m4vg7kfx9fs9f0jxvv4g76bmyss5gp90p05hc18";
-    rev = "333804ccf0c0339451accac023deeab9e5f7c002";
+    sha256 = "1az5vm14rdc3pa3l0wj180wpii14if16diril3gz8q9ip1215gwj";
+    rev = "7caf8bd76440c75dfe1070d3acfbd7891aea8fca";
     repo = "xxHash";
     owner = "Cyan4973";
   };
