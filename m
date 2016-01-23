From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psutil: 2.1.1 -> 3.4.2
Date: Sat, 23 Jan 2016 17:42:04 +0000
Message-ID: <12573.patch.e026568a2f98@nixpkgs.nixlore.dev>
In-Reply-To: <12573@nixpkgs.nixlore.dev>
References: <12573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12573/commits/e026568a2f9882e996bc7d13f090ad587d51546e
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7292b8126227..963b54496723 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14536,11 +14536,11 @@ in modules // {
 
   psutil = buildPythonPackage rec {
     name = "psutil-${version}";
-    version = "2.1.1";
+    version = "3.4.2";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/p/psutil/${name}.tar.gz";
-      sha256 = "14smqj57yjrm6hjz5n2annkgv0kmxckdhqvfx784f4d4lr52m0dz";
+      sha256 = "09dp2cwvydqzjxl6nrrpilxf0xsx45fdl3id6s4a7nk6lwda0zxi";
     };
 
     # failed tests: https://code.google.com/p/psutil/issues/detail?id=434
