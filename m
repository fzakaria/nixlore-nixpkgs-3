From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scsh: Mark as broken
Date: Sun, 19 Jul 2015 15:56:23 +0000
Message-ID: <8893.patch.bb7b1f24dddd@nixpkgs.nixlore.dev>
In-Reply-To: <8893@nixpkgs.nixlore.dev>
References: <8893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8893/commits/bb7b1f24dddd259a595eb36a38cd36a1c82114e0
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/scsh/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/scsh/default.nix b/pkgs/development/interpreters/scsh/default.nix
index 98b4f55f79b8..35d093087f56 100644
--- a/pkgs/development/interpreters/scsh/default.nix
+++ b/pkgs/development/interpreters/scsh/default.nix
@@ -22,5 +22,7 @@ stdenv.mkDerivation {
     '';
     homepage = http://www.scsh.net/;
     license = stdenv.lib.licenses.bsd3;
+
+    broken = true;
   };
 }
