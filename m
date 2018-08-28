From: "Demyan Rogozhin" <demyan.rogozhin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] particl-core: 0.16.1 -> 0.16.2
Date: Tue, 28 Aug 2018 20:48:05 +0000
Message-ID: <45718.patch.df4150131db5@nixpkgs.nixlore.dev>
In-Reply-To: <45718@nixpkgs.nixlore.dev>
References: <45718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45718/commits/df4150131db56c3dc3fa34a9f19a721b9678c131
X-GitHub-Login: demyanrogozhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/particl/particl-core/releases/tag/v0.16.2.0
---
 pkgs/applications/altcoins/particl/particl-core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/altcoins/particl/particl-core.nix b/pkgs/applications/altcoins/particl/particl-core.nix
index 331e169cf3f3..a06f373683a9 100644
--- a/pkgs/applications/altcoins/particl/particl-core.nix
+++ b/pkgs/applications/altcoins/particl/particl-core.nix
@@ -16,11 +16,11 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "particl-core-${version}";
-  version     = "0.16.1.0";
+  version     = "0.16.2.0";
 
   src = fetchurl {
     url = "https://github.com/particl/particl-core/archive/v${version}.tar.gz";
-    sha256 = "0rfqywyrl6cgxn3ba91zsa88ph2yf9d1vn706xpyz19pfb6mjfbg";
+    sha256 = "1d2vvg7avlhsg0rcpd5pbzafnk1w51a2y29xjjkpafi6iqs2l617";
   };
 
   nativeBuildInputs = [ pkgconfig autoreconfHook ];
