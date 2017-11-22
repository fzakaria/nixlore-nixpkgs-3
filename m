From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simp_le: 0.6.1 -> 0.6.2
Date: Wed, 22 Nov 2017 18:42:15 +0000
Message-ID: <31944.patch.24b50323f752@nixpkgs.nixlore.dev>
In-Reply-To: <31944@nixpkgs.nixlore.dev>
References: <31944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31944/commits/24b50323f752742e99822e5c3c88fa61da8611a6
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

according to the changelog, this release of simp_le will be
future-proof by not hard-coding the TOS checksum
---
 pkgs/tools/admin/simp_le/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
index f66fd6b00afb..ae5364483821 100644
--- a/pkgs/tools/admin/simp_le/default.nix
+++ b/pkgs/tools/admin/simp_le/default.nix
@@ -2,12 +2,12 @@
 
 pythonPackages.buildPythonApplication rec {
   pname = "simp_le-client";
-  version = "0.6.1";
+  version = "0.6.2";
   name = "${pname}-${version}";
 
   src = pythonPackages.fetchPypi {
     inherit pname version;
-    sha256 = "0x4fky9jizs3xi55cdy217cvm3ikpghiabysan71b07ackkdfj6k";
+    sha256 = "1kk9k2gcxc18b1nn563xv74rx2cf8jh4j3gvbsvbk1a4wps3za22";
   };
 
   checkPhase = ''
