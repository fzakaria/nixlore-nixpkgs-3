From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/95] pyrax: 1.7.4 -> 1.8.2
Date: Thu, 26 Jun 2014 01:44:49 +0000
Message-ID: <3085.patch.5fa0e6458359@nixpkgs.nixlore.dev>
In-Reply-To: <3085@nixpkgs.nixlore.dev>
References: <3085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3085/commits/5fa0e6458359f0a88ee1d568dac35698231de7c7
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2bb5f2c58f7e..d4b78e11c89b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5926,11 +5926,11 @@ rec {
   };
 
   pyrax = buildPythonPackage rec {
-    name = "pyrax-1.7.3";
+    name = "pyrax-1.8.2";
 
     src = fetchurl {
       url = "http://pypi.python.org/packages/source/p/pyrax/${name}.tar.gz";
-      sha256 = "1br2kspw0sn7xgkk7z93h72s2v3qm88jvi4213zgz90jhzjj42bv";
+      sha256 = "0hvim60bhgfj91m7pp8jfmb49f087xqlgkqa505zw28r7yl0hcfp";
     };
 
     meta = {
