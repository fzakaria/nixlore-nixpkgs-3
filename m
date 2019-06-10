From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xpra: 2.5 -> 2.5.2
Date: Mon, 10 Jun 2019 03:04:22 +0000
Message-ID: <62920.patch.b6d3f6e39072@nixpkgs.nixlore.dev>
In-Reply-To: <62920@nixpkgs.nixlore.dev>
References: <62920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62920/commits/b6d3f6e39072d1018bbfc801582865dcce4ad684
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.devloop.org.uk/pipermail/shifter-users/2019-June/002344.html
---
 pkgs/tools/X11/xpra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index efafbb3692ed..7bc5ee290364 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -14,11 +14,11 @@ let
   xf86videodummy = callPackage ./xf86videodummy { };
 in buildPythonApplication rec {
   pname = "xpra";
-  version = "2.5";
+  version = "2.5.2";
 
   src = fetchurl {
     url = "https://xpra.org/src/${pname}-${version}.tar.xz";
-    sha256 = "0q6c7ijgpp2wk6jlh0pzqki1w60i36wyl2zfwkg0gpdh40ypab3x";
+    sha256 = "1zbh2990crrxp02c554yh30f0s9znm6iiiklkw8vpxrlmdv1z8ks";
   };
 
   patches = [
