From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/39] reno: 2.3.2 -> 2.6.0
Date: Tue, 12 Dec 2017 15:17:42 +0000
Message-ID: <32602.patch.86a08d66a920@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/86a08d66a9209548f2908004ed63f1ccb9380e4a
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/reno/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/reno/default.nix b/pkgs/development/tools/reno/default.nix
index 35aab138292d..4a162750e682 100644
--- a/pkgs/development/tools/reno/default.nix
+++ b/pkgs/development/tools/reno/default.nix
@@ -2,11 +2,11 @@
 
 with pythonPackages; buildPythonApplication rec {
   name = "reno-${version}";
-  version = "2.3.2";
+  version = "2.6.0";
 
   src = fetchurl {
     url = "mirror://pypi/r/reno/${name}.tar.gz";
-    sha256 = "018vl9fj706jjf07xdx8q6761s53mrihjn69yjq09gp0vmp1g7i4";
+    sha256 = "0cq6msiqx4g8azlwk8v6n0vvbngbqvjzskrq36dqkvcvaxaqc3py";
   };
 
   # Don't know how to make tests pass
