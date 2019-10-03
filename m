From: "Nathan van Doorn" <nathan@myrtlesoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.asyncpg: fix hash of patch
Date: Thu, 03 Oct 2019 16:22:41 +0000
Message-ID: <70338.patch.109b4219b944@nixpkgs.nixlore.dev>
In-Reply-To: <70338@nixpkgs.nixlore.dev>
References: <70338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70338/commits/109b4219b944c8a76caa87affdd3ebcb1484e190
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncpg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asyncpg/default.nix b/pkgs/development/python-modules/asyncpg/default.nix
index a71ffd853675..6722d3ee0fd6 100644
--- a/pkgs/development/python-modules/asyncpg/default.nix
+++ b/pkgs/development/python-modules/asyncpg/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   patches = [
     (fetchpatch {
       url = "https://github.com/MagicStack/asyncpg/commit/aaeb7076e5acb045880b46155014c0640624797e.patch";
-      sha256 = "0r6g6pvb39vzci8g67mv9rlrvavqvfz6vlv8988wv53bpz1mss3p";
+      sha256 = "0l420cmk7469wgb1xq2rxinvja1f2brb5cm4smj2s2wqgymbrf6h";
     })
   ];
 
