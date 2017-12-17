From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] fixup! pythonPackages.arxiv2bib: init at 1.0.8
Date: Sun, 17 Dec 2017 14:34:50 +0000
Message-ID: <32760.patch.de3e85a7abf8@nixpkgs.nixlore.dev>
In-Reply-To: <32760@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760/commits/de3e85a7abf8c0035af2ae544e9743532a0d3d58
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arxiv2bib/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/arxiv2bib/default.nix b/pkgs/development/python-modules/arxiv2bib/default.nix
index 5593428e729e..be25f4949c27 100644
--- a/pkgs/development/python-modules/arxiv2bib/default.nix
+++ b/pkgs/development/python-modules/arxiv2bib/default.nix
@@ -3,7 +3,6 @@
 buildPythonPackage rec {
   pname = "arxiv2bib";
   version = "1.0.8";
-  name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
@@ -15,7 +14,6 @@ buildPythonPackage rec {
     description = "Get arXiv.org metadata in BibTeX format";
     license     = stdenv.lib.licenses.bsd;
     maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
-    platforms   = stdenv.lib.platforms.unix;
   };
 }
 
