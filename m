From: "Edward O'Callaghan" <eocallaghan@alterapraxis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] version-management/gitolite: Bump version 3.6.1 -> 3.6.2
Date: Wed, 28 Jan 2015 08:22:55 +0000
Message-ID: <6019.patch.e30731b8bf6b@nixpkgs.nixlore.dev>
In-Reply-To: <6019@nixpkgs.nixlore.dev>
References: <6019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6019/commits/e30731b8bf6be18c4d09bc3a0262393db6b216da
X-GitHub-Login: victoredwardocallaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Edward O'Callaghan <eocallaghan@alterapraxis.com>
---
 pkgs/applications/version-management/gitolite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/gitolite/default.nix b/pkgs/applications/version-management/gitolite/default.nix
index 67e3cba70ca0..72640662ead6 100644
--- a/pkgs/applications/version-management/gitolite/default.nix
+++ b/pkgs/applications/version-management/gitolite/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "gitolite-${version}";
-  version = "3.6.1";
+  version = "3.6.2";
 
   src = fetchurl {
     url = "https://github.com/sitaramc/gitolite/archive/v${version}.tar.gz";
-    sha256 = "0sizzv705aypasi9vf9kmdbzcl3gmyfxg9dwdl5prn64biqkvq3y";
+    sha256 = "1gsgzi9ayb4rablki3mqr11b0h8db4xg43df660marfpacmkfb01";
   };
 
   buildInputs = [ perl git ];
