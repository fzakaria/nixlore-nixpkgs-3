From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.redis-om: relax python-ulid
Date: Sat, 26 Dec 2026 20:32:12 +0000
Message-ID: <607759.patch.3fa42da5d652@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/3fa42da5d6523732c3a5f85129a5353d54fc4726
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/redis-om/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/redis-om/default.nix b/pkgs/development/python-modules/redis-om/default.nix
index dd923a48d3d0..9d8aa8a92c84 100644
--- a/pkgs/development/python-modules/redis-om/default.nix
+++ b/pkgs/development/python-modules/redis-om/default.nix
@@ -34,6 +34,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "more-itertools"
+    "python-ulid"
     "redis"
   ];
 
