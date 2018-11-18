From: "Maximilian Bode" <maximilian.bode@tngtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doitlive: 4.1.0 -> 4.2.0
Date: Sun, 18 Nov 2018 14:34:17 +0000
Message-ID: <50593.patch.14dfb3737779@nixpkgs.nixlore.dev>
In-Reply-To: <50593@nixpkgs.nixlore.dev>
References: <50593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50593/commits/14dfb3737779a2d079838ed59459309452915dfb
X-GitHub-Login: mbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/doitlive/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/doitlive/default.nix b/pkgs/tools/misc/doitlive/default.nix
index d322a19c98a3..f18874e4f44a 100644
--- a/pkgs/tools/misc/doitlive/default.nix
+++ b/pkgs/tools/misc/doitlive/default.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "doitlive";
-  version = "4.1.0";
+  version = "4.2.0";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "0zkvmnv6adz0gyqiql8anpxnh8zzpqk0p2n0pf2kxy55010qs4wz";
+    sha256 = "0yabw2gqsjdivivlwsc2q7p3qq72cccx3xzfc1a4gd8d74f84nrw";
   };
 
   propagatedBuildInputs = with python3Packages; [ click click-completion click-didyoumean ];
