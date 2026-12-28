From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jarowinkler: 2.0.1 -> 2.1.0
Date: Mon, 28 Dec 2026 23:55:47 +0000
Message-ID: <608735.patch.74f617ff14f6@nixpkgs.nixlore.dev>
In-Reply-To: <608735@nixpkgs.nixlore.dev>
References: <608735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608735/commits/74f617ff14f642912e4f9b02522da71235cf7b9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jarowinkler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jarowinkler/default.nix b/pkgs/development/python-modules/jarowinkler/default.nix
index f5a2f2898251..b64f65d2b15a 100644
--- a/pkgs/development/python-modules/jarowinkler/default.nix
+++ b/pkgs/development/python-modules/jarowinkler/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "jarowinkler";
-  version = "2.0.1";
+  version = "2.1.0";
 
   pyproject = true;
 
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "rapidfuzz";
     repo = "JaroWinkler";
     tag = "v${version}";
-    hash = "sha256-B3upTBNqMyi+CH7Zx04wceEXjGJnr6S3BIl87AQkfbo=";
+    hash = "sha256-hj6T+pQZSYakbswHGX9gpjPBTljdx4wT0WiTROj1brg=";
   };
 
   build-system = [ setuptools ];
