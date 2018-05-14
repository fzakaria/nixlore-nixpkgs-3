From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.asyncssh: 1.12.2 -> 1.13.0
Date: Mon, 14 May 2018 23:13:45 +0000
Message-ID: <40527.patch.a58706374cad@nixpkgs.nixlore.dev>
In-Reply-To: <40527@nixpkgs.nixlore.dev>
References: <40527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40527/commits/a58706374cad96b85509768e44adfb5d3282a7d0
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncssh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index 8e945f9f5286..d5ab50dc9046 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -4,12 +4,12 @@
 
 buildPythonPackage rec {
   pname = "asyncssh";
-  version = "1.12.2";
+  version = "1.13.0";
   disabled = pythonOlder "3.4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "154zgl527dach974w8fad0aw326rnhxsrx79svad8vz7wn4dycv9";
+    sha256 = "1n75z4dvhzymd4n610dpwlq7wl8cyz1gxx9m7iq92pzhss5vgpfd";
   };
 
   propagatedBuildInputs = [ 
