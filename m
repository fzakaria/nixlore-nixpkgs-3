From: "Drakonis" <khronosforce@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gzdoom: 3.0.1 -> 3.1.0
Date: Fri, 02 Jun 2017 15:21:57 +0000
Message-ID: <26330.patch.0fbe724172a1@nixpkgs.nixlore.dev>
In-Reply-To: <26330@nixpkgs.nixlore.dev>
References: <26330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26330/commits/0fbe724172a1a54704f22d06b209f2a4122032a9
X-GitHub-Login: Drakonis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gzdoom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index 6e1a98bf258a..dc51a6f0cc0e 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   name = "gzdoom-${version}";
-  version = "3.0.1";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "coelckers";
     repo = "gzdoom";
     rev = "g${version}";
-    sha256 = "0s0hl7pa2gr3cm884q7np5naybhv4hqhbfd3s45a8hdf72n6c9cm";
+    sha256 = "02287xvlk4a07ssm9y9h5vfsvdssshz13n5bbz13pfcani5d9flv";
   };
 
   nativeBuildInputs = [ cmake makeWrapper ];
