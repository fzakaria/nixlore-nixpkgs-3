From: "Adam Beckmeyer" <adam_git@thebeckmeyers.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.markdown: 2.6.4 -> 2.6.7
Date: Sat, 24 Dec 2016 01:46:34 +0000
Message-ID: <21386.patch.ef9e7a8d882d@nixpkgs.nixlore.dev>
In-Reply-To: <21386@nixpkgs.nixlore.dev>
References: <21386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21386/commits/ef9e7a8d882d1f5b4f6f153771f630c5dbad9062
X-GitHub-Login: non-Jedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8cc49d53c704..aa94c114371b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14139,12 +14139,12 @@ in {
   };
 
   markdown = buildPythonPackage rec {
-    version = "2.6.4";
+    version = "2.6.7";
     name = "markdown-${version}";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/M/Markdown/Markdown-${version}.tar.gz";
-      sha256 = "1kll5b35wqkhvniwm2kh6rqc43wakv9ls0qm6g5318pjmbkywdp4";
+      sha256 = "1h055llfd0ps0ig7qb3v1j9068xv90dc9s7xkhkgz9zg8r4g5sys";
     };
 
     # error: invalid command 'test'
