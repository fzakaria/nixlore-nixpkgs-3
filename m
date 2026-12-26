From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.copier-template-tester: 3.0.0 -> 3.0.1
Date: Sat, 26 Dec 2026 05:12:39 +0000
Message-ID: <607522.patch.72543d3df975@nixpkgs.nixlore.dev>
In-Reply-To: <607522@nixpkgs.nixlore.dev>
References: <607522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607522/commits/72543d3df975f66b9d3a1b991664bd6c5b3904a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226051239.T_YQTVkwqBvmt2xvagjWI3z74IYPgMmh0flwwfw8wik@z>

---
 .../python-modules/copier-template-tester/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/copier-template-tester/default.nix b/pkgs/development/python-modules/copier-template-tester/default.nix
index 8b351e140cb9..5788975fe00c 100644
--- a/pkgs/development/python-modules/copier-template-tester/default.nix
+++ b/pkgs/development/python-modules/copier-template-tester/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "copier-template-tester";
-  version = "3.0.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KyleKing";
     repo = "copier-template-tester";
     tag = version;
-    hash = "sha256-eWTrrvZGucHYJVZfhCZSJJQGSqhXLSf8Rp4ZPsGxsIw=";
+    hash = "sha256-p/v4RiJzNcNj25pnkW9VVK9v7YnRqlhJDUbt8M4mZEw=";
   };
 
   build-system = [
