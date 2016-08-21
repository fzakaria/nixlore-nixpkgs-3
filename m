From: "Rommel M. Martinez" <ebzzry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emem: 0.2.25 -> 0.2.26
Date: Sun, 21 Aug 2016 15:31:43 +0000
Message-ID: <17894.patch.2818b3453756@nixpkgs.nixlore.dev>
In-Reply-To: <17894@nixpkgs.nixlore.dev>
References: <17894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17894/commits/2818b3453756ee564cef486e200c916eac8fe6d1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/emem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/emem/default.nix b/pkgs/applications/misc/emem/default.nix
index 488a7744d5da..f02dbe0fc180 100644
--- a/pkgs/applications/misc/emem/default.nix
+++ b/pkgs/applications/misc/emem/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "emem";
-  version = "0.2.25";
+  version = "0.2.26";
   name = "${pname}-${version}";
 
   inherit jdk;
 
   src = fetchurl {
     url = "https://github.com/ebzzry/${pname}/releases/download/v${version}/${pname}.jar";
-    sha256 = "16j3q0yvh5s32z0y515lyyn0g9ci9yw0vw0ka4sha7fgnynngyr6";
+    sha256 = "1qa3q2zgy20yq060b8gz5h7f5h8kbbk7rgfxvjbxllgd847qs4dy";
   };
 
   buildInputs = [ ];
