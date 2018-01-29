From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Fix maintainers
Date: Mon, 29 Jan 2018 10:56:35 +0000
Message-ID: <34379.patch.0dcd4f853bb9@nixpkgs.nixlore.dev>
In-Reply-To: <34379@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379/commits/0dcd4f853bb9974ee08f482ac57d91477a8b1995
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/profiling/pyprof2calltree/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/profiling/pyprof2calltree/default.nix b/pkgs/development/tools/profiling/pyprof2calltree/default.nix
index 48b8956bafc8..a4d83b7f0fbc 100644
--- a/pkgs/development/tools/profiling/pyprof2calltree/default.nix
+++ b/pkgs/development/tools/profiling/pyprof2calltree/default.nix
@@ -15,6 +15,6 @@ buildPythonApplication rec {
     description = "Help visualize profiling data from cProfile with kcachegrind and qcachegrind";
     homepage = https://pypi.python.org/pypi/pyprof2calltree/;
     license = licenses.mit;
-    maintainer = sfrijters;
+    maintainers = with maintainers; [ sfrijters ];
   };
 }
