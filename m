From: "Pierre-Etienne Meunier" <pierre-etienne.meunier@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update python-packages.nix
Date: Thu, 27 Apr 2017 08:10:23 +0000
Message-ID: <25256.patch.e2719aacb524@nixpkgs.nixlore.dev>
In-Reply-To: <25256@nixpkgs.nixlore.dev>
References: <25256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25256/commits/e2719aacb52415511963e6ecc15990a28e3727eb
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19f930763c0b..b907edad03b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22156,7 +22156,6 @@ in {
     };
   };
 
-
   qtconsole = callPackage ../development/python-modules/qtconsole { };
 
   quantities = buildPythonPackage rec {
