From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcrafter: added license and maintainer
Date: Fri, 08 May 2015 11:29:03 +0000
Message-ID: <7759.patch.2cd6b418b965@nixpkgs.nixlore.dev>
In-Reply-To: <7759@nixpkgs.nixlore.dev>
References: <7759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7759/commits/2cd6b418b9659546d1ead150562f35ea2184930d
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcrafter/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libcrafter/default.nix b/pkgs/development/libraries/libcrafter/default.nix
index e775e9ef63f7..04543511fc4a 100644
--- a/pkgs/development/libraries/libcrafter/default.nix
+++ b/pkgs/development/libraries/libcrafter/default.nix
@@ -22,5 +22,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = https://github.com/pellegre/libcrafter;
     description = "High level C++ network packet sniffing and crafting library";
+    license = stdenv.lib.licenses.bsd3;
+    maintainers = [ maintainers.lethalman ];
   };
 }
