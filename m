From: "Valentin Lorentz" <progval+github@progval.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/development/python-modules/limnoria/default.nix
Date: Sat, 11 Apr 2020 12:22:33 +0000
Message-ID: <84989.patch.be0d1f2e2aaf@nixpkgs.nixlore.dev>
In-Reply-To: <84989@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989/commits/be0d1f2e2aaf11643614e4bb63f3ba6d03fec0b5
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/limnoria/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
index 14ff86967a2e..192197644c3f 100644
--- a/pkgs/development/python-modules/limnoria/default.nix
+++ b/pkgs/development/python-modules/limnoria/default.nix
@@ -56,5 +56,4 @@ buildPythonPackage rec {
     maintainers = with maintainers; [ goibhniu ];
     broken = stdenv.isDarwin;
   };
-
 }
