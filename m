From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] typora: 0.9.64 -> 0.9.65
Date: Thu, 28 Feb 2019 16:22:41 +0000
Message-ID: <56533.patch.4f9a06f1e5ee@nixpkgs.nixlore.dev>
In-Reply-To: <56533@nixpkgs.nixlore.dev>
References: <56533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56533/commits/4f9a06f1e5ee63b0c24b882420af827f1cefc18f
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/typora/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/typora/default.nix b/pkgs/applications/editors/typora/default.nix
index ebd7c77f678c..158c191cdf0a 100644
--- a/pkgs/applications/editors/typora/default.nix
+++ b/pkgs/applications/editors/typora/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "typora";
-  version = "0.9.64";
+  version = "0.9.65";
 
   src = fetchurl {
     url = "https://www.typora.io/linux/typora_${version}_amd64.deb";
-    sha256 = "0dffydc11ys2i38gdy8080ph1xlbbzhcdcc06hyfv0dr0nf58a09";
+    sha256 = "1y2ydz1vcphcp8rzw9q1iray446xig3m48c8r50qs3bx6bfyf0g9";
   };
 
   nativeBuildInputs = [ dpkg makeWrapper wrapGAppsHook ];
