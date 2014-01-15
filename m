From: "Roger Mason" <rmason@mun.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] updated url for source code
Date: Wed, 15 Jan 2014 19:54:05 +0000
Message-ID: <1532.patch.5fa63946a495@nixpkgs.nixlore.dev>
In-Reply-To: <1532@nixpkgs.nixlore.dev>
References: <1532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1532/commits/5fa63946a495cb519ffda9305abfbac93133f385
X-GitHub-Login: sprock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pmount/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/pmount/default.nix b/pkgs/os-specific/linux/pmount/default.nix
index f966180a8b69..bcc523c12de3 100644
--- a/pkgs/os-specific/linux/pmount/default.nix
+++ b/pkgs/os-specific/linux/pmount/default.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   version = "0.9.23";
 
   src = fetchurl {
-    url = "mirror://debian/pool/main/p/pmount/pmount_${version}.orig.tar.bz2";
-    sha256 = "db38fc290b710e8e9e9d442da2fb627d41e13b3ee80326c15cc2595ba00ea036";
+    url = "https://launchpad.net/ubuntu/trusty/+source/pmount/0.9.23-2/+files/pmount_${version}.orig.tar.bz2";
+    sha256 = "0dm01sh5nnf2bk0jc0z87qxy2hbxcbxs4ba4kng8w3ki1clzqf6v";
   };
 
   buildInputs = [ intltool utillinux ];
