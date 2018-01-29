From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Add maintainer
Date: Mon, 29 Jan 2018 10:56:32 +0000
Message-ID: <34379.patch.870e395956d4@nixpkgs.nixlore.dev>
In-Reply-To: <34379@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379/commits/870e395956d4ea60541364962069d5be067f72a4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                         | 1 +
 pkgs/development/python-modules/pyprof2calltree/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 5614627db0d8..b506a6f9c91c 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -615,6 +615,7 @@
   sellout = "Greg Pfeil <greg@technomadic.org>";
   sepi = "Raffael Mancini <raffael@mancini.lu>";
   seppeljordan = "Sebastian Jordan <sebastian.jordan.mail@googlemail.com>";
+  sfrijters = "Stefan Frijters <sfrijters@gmail.com>";
   shanemikel = "Shane Pearlman <shanemikel1@gmail.com>";
   shawndellysse = "Shawn Dellysse <sdellysse@gmail.com>";
   sheenobu = "Sheena Artrip <sheena.artrip@gmail.com>";
diff --git a/pkgs/development/python-modules/pyprof2calltree/default.nix b/pkgs/development/python-modules/pyprof2calltree/default.nix
index dd8004882cc1..8fab392f4897 100644
--- a/pkgs/development/python-modules/pyprof2calltree/default.nix
+++ b/pkgs/development/python-modules/pyprof2calltree/default.nix
@@ -16,5 +16,6 @@ buildPythonApplication rec {
     description = "Help visualize profiling data from cProfile with kcachegrind and qcachegrind";
     homepage = https://pypi.python.org/pypi/pyprof2calltree/;
     license = licenses.mit;
+    maintainer = sfrijters;
   };
 }
