From: "Lucio Delelis" <ldelelis@est.frba.utn.edu.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.python-language-server: 0.27.0 -> 0.28.1
Date: Sun, 25 Aug 2019 01:39:05 +0000
Message-ID: <67421.patch.ab73c723b3f4@nixpkgs.nixlore.dev>
In-Reply-To: <67421@nixpkgs.nixlore.dev>
References: <67421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67421/commits/ab73c723b3f4dc7a3f089163d473138e4427d450
X-GitHub-Login: ldelelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-language-server/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-language-server/default.nix b/pkgs/development/python-modules/python-language-server/default.nix
index 084432061d1e..6b25ba93ef9b 100644
--- a/pkgs/development/python-modules/python-language-server/default.nix
+++ b/pkgs/development/python-modules/python-language-server/default.nix
@@ -21,13 +21,13 @@ in
 
 buildPythonPackage rec {
   pname = "python-language-server";
-  version = "0.27.0";
+  version = "0.28.1";
 
   src = fetchFromGitHub {
     owner = "palantir";
     repo = "python-language-server";
     rev = version;
-    sha256 = "158wxj2w880jrab7mi4fb3xqnjhmfixqacxjp7whf7jy3zxqrq38";
+    sha256 = "0xa0zw7hlfqqa305ic4csgfmlbxhklb5xzx72mfkcz8gcc0f5qwd";
   };
 
   # The tests require all the providers, disable otherwise.
