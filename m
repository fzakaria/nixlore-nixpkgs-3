From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] werkzeug: 0.11.10 -> 0.12.2
Date: Fri, 01 Sep 2017 16:40:03 +0000
Message-ID: <28858.patch.2c2132324766@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/2c21323247660dc94d6fe21c23b67f06a570fda2
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 24500479787e..1e60dde80b36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23910,11 +23910,12 @@ EOF
 
 
   werkzeug = buildPythonPackage rec {
-    name = "Werkzeug-0.11.10";
+    name = "Werkzeug-${version}";
+    version = "0.12.2";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/W/Werkzeug/${name}.tar.gz";
-      sha256 = "1vpf98k4jp4yhbv2jbyq8dj5fdasrd26rkq34pacs5n7mkxxlr6c";
+      sha256 = "09mv4cya3lywkn4mi3qrqmjgwiw99kdk03dk912j8da6ny3pnflh";
     };
 
     LC_ALL = "en_US.UTF-8";
