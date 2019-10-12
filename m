From: =?utf-8?q?G=C3=BCrkan_G=C3=BCr?= <gurkan.gur@innogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passExtensions.pass-genphrase: 0.1 -> 0.2
Date: Sat, 12 Oct 2019 12:55:05 +0000
Message-ID: <71032.patch.b633145e7846@nixpkgs.nixlore.dev>
In-Reply-To: <71032@nixpkgs.nixlore.dev>
References: <71032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71032/commits/b633145e7846bfedeedaa2b88b746a67a7cd953e
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pass/extensions/genphrase.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/pass/extensions/genphrase.nix b/pkgs/tools/security/pass/extensions/genphrase.nix
index c031c59e3f63..187852e8b55a 100644
--- a/pkgs/tools/security/pass/extensions/genphrase.nix
+++ b/pkgs/tools/security/pass/extensions/genphrase.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pass-genphrase";
-  version = "0.1";
+  version = "0.2";
 
   src = fetchFromGitHub {
     owner = "congma";
     repo = "pass-genphrase";
     rev = version;
-    sha256 = "0vcg3b79n1r949qfn8ns85bq2mfsmbf4jw2dlzif8425n8ppfsgd";
+    sha256 = "1sdkmz5s6wdx4vdlgqf5kmyrm17zwzy3n52s13qpx32bnnajap1h";
   };
 
   dontBuild = true;
