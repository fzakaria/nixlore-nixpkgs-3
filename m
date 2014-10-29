From: "Jonathan Rudenberg" <jonathan@titanous.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix quassel sha256
Date: Wed, 29 Oct 2014 14:52:48 +0000
Message-ID: <4717.patch.416137fc48e0@nixpkgs.nixlore.dev>
In-Reply-To: <4717@nixpkgs.nixlore.dev>
References: <4717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4717/commits/416137fc48e03eca83c8130c2700123577388e62
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/quassel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/irc/quassel/default.nix b/pkgs/applications/networking/irc/quassel/default.nix
index 10d93994bade..1349e71a791a 100644
--- a/pkgs/applications/networking/irc/quassel/default.nix
+++ b/pkgs/applications/networking/irc/quassel/default.nix
@@ -20,7 +20,7 @@ in with stdenv; mkDerivation rec {
 
   src = fetchurl {
     url = "http://quassel-irc.org/pub/quassel-${version}.tar.bz2";
-    sha256 = "106zjn705vyh0msqwg3v4dhaahffhkn1bmfsljdz57jd539bf5qd";
+    sha256 = "01251y5i1fvm6s2g9acxaczk2jdyw1byr45q41q0yh9apjw938cr";
   };
 
   enableParallelBuilding = true;
