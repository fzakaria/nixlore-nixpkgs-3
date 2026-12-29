From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bibtexparser_2: 2.1.0 -> 2.1.1
Date: Tue, 29 Dec 2026 17:15:19 +0000
Message-ID: <609023.patch.29a7ebde0763@nixpkgs.nixlore.dev>
In-Reply-To: <609023@nixpkgs.nixlore.dev>
References: <609023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609023/commits/29a7ebde0763c4b7d91b84481126b5f99bd8a2bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bibtexparser/2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bibtexparser/2.nix b/pkgs/development/python-modules/bibtexparser/2.nix
index 67cbb2d45bcb..3e1424b16825 100644
--- a/pkgs/development/python-modules/bibtexparser/2.nix
+++ b/pkgs/development/python-modules/bibtexparser/2.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "bibtexparser";
-  version = "2.1.0";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sciunto-org";
     repo = "python-bibtexparser";
     tag = "v${version}";
-    hash = "sha256-ZapMA1x+DUjZuq7RAK3pADuPJuvWXyEuDBfLcEf+Z7Q=";
+    hash = "sha256-raBqywO0x3AQKr3HboAkrRt/Lg6czxaHmHxyXVIu49s=";
   };
 
   build-system = [ setuptools ];
