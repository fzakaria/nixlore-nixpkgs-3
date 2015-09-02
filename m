From: "Shaun Bruce" <shaun.bruce@seagate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated atom to 1.0.10
Date: Wed, 02 Sep 2015 14:20:21 +0000
Message-ID: <9605.patch.6a974efdd2ae@nixpkgs.nixlore.dev>
In-Reply-To: <9605@nixpkgs.nixlore.dev>
References: <9605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9605/commits/6a974efdd2aeadab5e123650e97af27162518c45
X-GitHub-Login: sbruce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/atom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index fc2f9265ed67..c32ab32e9e95 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -16,11 +16,11 @@ let
   };
 in stdenv.mkDerivation rec {
   name = "atom-${version}";
-  version = "1.0.0";
+  version = "1.0.10";
 
   src = fetchurl {
     url = "https://github.com/atom/atom/releases/download/v${version}/atom-amd64.deb";
-    sha256 = "434be52726fed9804ddb8c07dba200d774d145d0a870d2a013b5f95eb882fa7e";
+    sha256 = "16rbp76c46n24a9a3cygg94bx6y7j038h34w4qr7j24aiy5bfzwv";
     name = "${name}.deb";
   };
 
