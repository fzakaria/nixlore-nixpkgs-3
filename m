From: "Sami BOUHLEL" <sami.bouhlel@predictix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added support for boto 2.38.0
Date: Thu, 28 May 2015 20:35:17 +0000
Message-ID: <8048.patch.385936f7d946@nixpkgs.nixlore.dev>
In-Reply-To: <8048@nixpkgs.nixlore.dev>
References: <8048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8048/commits/385936f7d946c553abc78b408786e064242c1e0f
X-GitHub-Login: Bsami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc6b79a86e4a..b95c90efab3f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1294,11 +1294,11 @@ let
 
   boto = buildPythonPackage rec {
     name = "boto-${version}";
-    version = "2.36.0";
+    version = "2.38.0";
 
     src = pkgs.fetchurl {
       url = "https://github.com/boto/boto/archive/${version}.tar.gz";
-      sha256 = "1zrlmri89q2090yh9ylx798q4yk54y39v7w7xj101fnwc1r6jlqr";
+      sha256 = "f2659f9b9d4f183a997ad0fc87f99f8cd3998df887fdadd3b776dada2b1df550";
     };
 
     checkPhase = ''
