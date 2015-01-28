From: "Edward O'Callaghan" <eocallaghan@alterapraxis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nfs-utils: update from 1.2.5 to 1.3.1
Date: Wed, 28 Jan 2015 08:22:59 +0000
Message-ID: <6019.patch.6c4dcc6ab199@nixpkgs.nixlore.dev>
In-Reply-To: <6019@nixpkgs.nixlore.dev>
References: <6019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6019/commits/6c4dcc6ab199aa72fab0c276f3476fc526474931
X-GitHub-Login: victoredwardocallaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially fixes CVE-2013-1923.
---
 pkgs/os-specific/linux/nfs-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
index 6b30104b0833..69d2ec8b36f6 100644
--- a/pkgs/os-specific/linux/nfs-utils/default.nix
+++ b/pkgs/os-specific/linux/nfs-utils/default.nix
@@ -3,11 +3,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "nfs-utils-1.2.5";
+  name = "nfs-utils-1.3.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/nfs/${name}.tar.bz2";
-    sha256 = "16ssfkj36ljifyaskgwpd3ys8ylhi5gasq88aha3bhg5dr7yv59m";
+    sha256 = "1lxfjl6mzdfn7kw2hcn40q9xn40a539iv7spzqbj1sfkvzxlm33l";
   };
 
   buildInputs =
