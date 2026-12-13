From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.safelz4: update description
Date: Sun, 13 Dec 2026 11:09:08 +0000
Message-ID: <601803.patch.eeb9ce20cfb3@nixpkgs.nixlore.dev>
In-Reply-To: <601803@nixpkgs.nixlore.dev>
References: <601803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601803/commits/eeb9ce20cfb3a97c93a5b83f836fbdebbbd16cc0
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213110908.RS4GOvdp1UYa9YsJuMRs6Ht3_jXvZXb_L5dyXUHoOU8@z>

---
 pkgs/development/python-modules/safelz4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/safelz4/default.nix b/pkgs/development/python-modules/safelz4/default.nix
index 3e0ad77b8467..18b1c8c1b31c 100644
--- a/pkgs/development/python-modules/safelz4/default.nix
+++ b/pkgs/development/python-modules/safelz4/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    description = "Python bindings for lz4_flex, the fastest pure-Rust implementation of the LZ4 compression algorithm";
+    description = "Python bindings for LZ4 block and frame compression with lz4rip";
     homepage = "https://github.com/LVivona/safelz4";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nim65s ];
