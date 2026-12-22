From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove tochiaha
Date: Tue, 22 Dec 2026 19:13:30 +0000
Message-ID: <606072.patch.84f0741ce037@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/84f0741ce0374fe97b779c8615862488406042e7
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dhcpig: remove tochiaha from maintainers

eyewitness: remove tochiaha from maintainers

firewalk: remove tochiaha from maintainers

hellmaker: remove tochiaha from maintainers

mybbscan: remove tochiaha from maintainers

openscap: remove tochiaha from maintainers

ophcrack: remove tochiaha from maintainers

rainbowcrack: remove tochiaha from maintainers

rfdump: remove tochiaha from maintainers

scap-security-guide: remove tochiaha from maintainers

seclists: remove tochiaha from maintainers

thc-secure-delete: remove tochiaha from maintainers

torctl: remove tochiaha from maintainers

unhide-gui: remove tochiaha from maintainers

unhide: remove tochiaha from maintainers

xmltoman: remove tochiaha from maintainers

yaml-filter: remove tochiaha from maintainers

python3Packages.compliance-trestle: remove tochiaha from maintainers

python3Packages.cpe: remove tochiaha from maintainers

python3Packages.datamodel-code-generator: remove tochiaha from maintainers

python3Packages.free-proxy: remove tochiaha from maintainers

python3Packages.genson: remove tochiaha from maintainers

python3Packages.huepy: remove tochiaha from maintainers

python3Packages.ilcli: remove tochiaha from maintainers

python3Packages.json2html: remove tochiaha from maintainers

python3Packages.pcre2-py: remove tochiaha from maintainers

python3Packages.pip-chill: remove tochiaha from maintainers

python3Packages.pycompliance: remove tochiaha from maintainers

python3Packages.pytest-responses: remove tochiaha from maintainers

python3Packages.sphinxcontrib-jinjadomain: remove tochiaha from maintainers

python3Packages.ssort: remove tochiaha from maintainers

postgresqlPackages.pg-gvm: remove tochiaha from maintainers
---
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/by-name/dh/dhcpig/package.nix                          | 2 +-
 pkgs/by-name/ey/eyewitness/package.nix                      | 2 +-
 pkgs/by-name/fi/firewalk/package.nix                        | 2 +-
 pkgs/by-name/he/hellmaker/package.nix                       | 2 +-
 pkgs/by-name/my/mybbscan/package.nix                        | 2 +-
 pkgs/by-name/op/openscap/package.nix                        | 2 +-
 pkgs/by-name/op/ophcrack/package.nix                        | 2 +-
 pkgs/by-name/ra/rainbowcrack/package.nix                    | 2 +-
 pkgs/by-name/rf/rfdump/package.nix                          | 2 +-
 pkgs/by-name/sc/scap-security-guide/package.nix             | 5 +----
 pkgs/by-name/se/seclists/package.nix                        | 5 +----
 pkgs/by-name/th/thc-secure-delete/package.nix               | 2 +-
 pkgs/by-name/to/torctl/package.nix                          | 2 +-
 pkgs/by-name/un/unhide-gui/package.nix                      | 2 +-
 pkgs/by-name/un/unhide/package.nix                          | 2 +-
 pkgs/by-name/xm/xmltoman/package.nix                        | 2 +-
 pkgs/by-name/ya/yaml-filter/package.nix                     | 2 +-
 .../python-modules/compliance-trestle/default.nix           | 2 +-
 pkgs/development/python-modules/cpe/default.nix             | 2 +-
 .../python-modules/datamodel-code-generator/default.nix     | 5 +----
 pkgs/development/python-modules/free-proxy/default.nix      | 2 +-
 pkgs/development/python-modules/genson/default.nix          | 2 +-
 pkgs/development/python-modules/huepy/default.nix           | 2 +-
 pkgs/development/python-modules/ilcli/default.nix           | 2 +-
 pkgs/development/python-modules/json2html/default.nix       | 2 +-
 pkgs/development/python-modules/pcre2-py/default.nix        | 2 +-
 pkgs/development/python-modules/pip-chill/default.nix       | 2 +-
 pkgs/development/python-modules/pycompliance/default.nix    | 2 +-
 .../development/python-modules/pytest-responses/default.nix | 2 +-
 .../python-modules/sphinxcontrib-jinjadomain/default.nix    | 2 +-
 pkgs/development/python-modules/ssort/default.nix           | 2 +-
 pkgs/servers/sql/postgresql/ext/pg-gvm.nix                  | 2 +-
 33 files changed, 32 insertions(+), 47 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9245ff4ed7f1..5a76c2b7ab41 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30801,12 +30801,6 @@
     githubId = 93312805;
     name = "Tobi Oloke";
   };
-  tochiaha = {
-    email = "tochiahan@proton.me";
-    github = "Tochiaha";
-    githubId = 74688871;
-    name = "Tochukwu Ahanonu";
-  };
   toelke = {
     name = "Philipp Riederer";
     email = "philipp@riederer.email";
diff --git a/pkgs/by-name/dh/dhcpig/package.nix b/pkgs/by-name/dh/dhcpig/package.nix
index af596e29db95..1a5ef634ea0d 100644
--- a/pkgs/by-name/dh/dhcpig/package.nix
+++ b/pkgs/by-name/dh/dhcpig/package.nix
@@ -32,7 +32,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "Tool to perform advanced DHCP exhaustion attack";
     homepage = "https://github.com/kamorin/DHCPig";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "dhcpig";
   };
 })
diff --git a/pkgs/by-name/ey/eyewitness/package.nix b/pkgs/by-name/ey/eyewitness/package.nix
index 744bb711ba95..b603759f97f9 100644
--- a/pkgs/by-name/ey/eyewitness/package.nix
+++ b/pkgs/by-name/ey/eyewitness/package.nix
@@ -69,7 +69,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/redsiege/EyeWitness";
     changelog = "https://github.com/redsiege/EyeWitness/blob/${finalAttrs.src.rev}/CHANGELOG";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "eye-witness";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/fi/firewalk/package.nix b/pkgs/by-name/fi/firewalk/package.nix
index 9d58cb894888..7e5405322959 100644
--- a/pkgs/by-name/fi/firewalk/package.nix
+++ b/pkgs/by-name/fi/firewalk/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "firewalk";
     homepage = "http://packetfactory.openwall.net/projects/firewalk/";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/he/hellmaker/package.nix b/pkgs/by-name/he/hellmaker/package.nix
index a8a6d6c1bbe8..0031fbb89db8 100644
--- a/pkgs/by-name/he/hellmaker/package.nix
+++ b/pkgs/by-name/he/hellmaker/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     description = "Generate FUD backdoors";
     homepage = "https://github.com/0xNinjaCyclone/hellMaker";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "hellmaker";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/my/mybbscan/package.nix b/pkgs/by-name/my/mybbscan/package.nix
index 193b0ac3c9b4..c9f1363bf46f 100644
--- a/pkgs/by-name/my/mybbscan/package.nix
+++ b/pkgs/by-name/my/mybbscan/package.nix
@@ -38,7 +38,7 @@ python3Packages.buildPythonPackage rec {
     homepage = "https://github.com/0xB9/MyBBscan";
     # https://github.com/0xB9/MyBBscan/issues/12
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "mybbscan";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
index 71ddd49870d0..a2cbce971368 100644
--- a/pkgs/by-name/op/openscap/package.nix
+++ b/pkgs/by-name/op/openscap/package.nix
@@ -159,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/OpenSCAP/openscap";
     changelog = "https://github.com/OpenSCAP/openscap/blob/${finalAttrs.src.rev}/NEWS";
     license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "oscap";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
index d24e606734db..2ac57f3be887 100644
--- a/pkgs/by-name/op/ophcrack/package.nix
+++ b/pkgs/by-name/op/ophcrack/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Free Windows password cracker based on rainbow tables";
     homepage = "https://ophcrack.sourceforge.io";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "ophcrack";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
index 40ddf8df8963..872a0d588db9 100644
--- a/pkgs/by-name/ra/rainbowcrack/package.nix
+++ b/pkgs/by-name/ra/rainbowcrack/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Rainbow table generator used for password cracking";
     homepage = "http://project-rainbowcrack.com";
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     license = lib.licenses.unfree;
     mainProgram = "rcrack";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/by-name/rf/rfdump/package.nix b/pkgs/by-name/rf/rfdump/package.nix
index 5c9c40746e70..6d64f6c413c9 100644
--- a/pkgs/by-name/rf/rfdump/package.nix
+++ b/pkgs/by-name/rf/rfdump/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.rfdump.org/";
     changelog = "https://salsa.debian.org/pkg-security-team/rfdump/-/blob/debian/master/ChangeLog";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "rfdump";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/sc/scap-security-guide/package.nix b/pkgs/by-name/sc/scap-security-guide/package.nix
index 10826a3cf1d6..b93439f87dfe 100644
--- a/pkgs/by-name/sc/scap-security-guide/package.nix
+++ b/pkgs/by-name/sc/scap-security-guide/package.nix
@@ -78,10 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Security automation content in SCAP, Bash, Ansible, and other formats";
     homepage = "https://github.com/ComplianceAsCode/content";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      robsliwi
-      tochiaha
-    ];
+    maintainers = with lib.maintainers; [ robsliwi ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/se/seclists/package.nix b/pkgs/by-name/se/seclists/package.nix
index 8d1907d70676..a6fc2144277b 100644
--- a/pkgs/by-name/se/seclists/package.nix
+++ b/pkgs/by-name/se/seclists/package.nix
@@ -29,9 +29,6 @@ stdenvNoCC.mkDerivation {
     description = "Collection of multiple types of lists used during security assessments, collected in one place";
     homepage = "https://github.com/danielmiessler/seclists";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      tochiaha
-      pamplemousse
-    ];
+    maintainers = with lib.maintainers; [ pamplemousse ];
   };
 }
diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
index 484327310caa..5e59a76834d8 100644
--- a/pkgs/by-name/th/thc-secure-delete/package.nix
+++ b/pkgs/by-name/th/thc-secure-delete/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/gordrs/thc-secure-delete";
     changelog = "https://github.com/gordrs/thc-secure-delete/blob/v${finalAttrs.version}/CHANGES";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "srm";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/to/torctl/package.nix b/pkgs/by-name/to/torctl/package.nix
index 5bcb7a5f48e9..ca94c542290f 100644
--- a/pkgs/by-name/to/torctl/package.nix
+++ b/pkgs/by-name/to/torctl/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Script to redirect all traffic through tor network including dns queries for anonymizing entire system";
     homepage = "https://github.com/BlackArch/torctl";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "torctl";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/un/unhide-gui/package.nix b/pkgs/by-name/un/unhide-gui/package.nix
index c93a34ea557e..8fad6729a499 100644
--- a/pkgs/by-name/un/unhide-gui/package.nix
+++ b/pkgs/by-name/un/unhide-gui/package.nix
@@ -53,7 +53,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/YJesus/Unhide";
     changelog = "https://github.com/YJesus/Unhide/blob/${finalAttrs.src.rev}/NEWS";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "unhide-gui";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/un/unhide/package.nix b/pkgs/by-name/un/unhide/package.nix
index 2981a313bdd5..9e16081d996c 100644
--- a/pkgs/by-name/un/unhide/package.nix
+++ b/pkgs/by-name/un/unhide/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/YJesus/Unhide";
     changelog = "https://github.com/YJesus/Unhide/blob/${finalAttrs.src.rev}/NEWS";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "unhide";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/xm/xmltoman/package.nix b/pkgs/by-name/xm/xmltoman/package.nix
index 623acca6b97f..f5c4d1939f9a 100644
--- a/pkgs/by-name/xm/xmltoman/package.nix
+++ b/pkgs/by-name/xm/xmltoman/package.nix
@@ -64,7 +64,7 @@ stdenvNoCC.mkDerivation rec {
     description = "Two very simple scripts for converting xml to groff or html";
     homepage = "https://github.com/atsb/xmltoman";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "xmltoman";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/ya/yaml-filter/package.nix b/pkgs/by-name/ya/yaml-filter/package.nix
index ff91ba1890d9..f91a96192ccb 100644
--- a/pkgs/by-name/ya/yaml-filter/package.nix
+++ b/pkgs/by-name/ya/yaml-filter/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "YAML document filtering for libyaml";
     homepage = "https://github.com/OpenSCAP/yaml-filter";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "yamlp";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/development/python-modules/compliance-trestle/default.nix b/pkgs/development/python-modules/compliance-trestle/default.nix
index 481721353565..a5946c73aaf0 100644
--- a/pkgs/development/python-modules/compliance-trestle/default.nix
+++ b/pkgs/development/python-modules/compliance-trestle/default.nix
@@ -124,7 +124,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/oscal-compass/compliance-trestle";
     changelog = "https://github.com/oscal-compass/compliance-trestle/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "trestle";
   };
 })
diff --git a/pkgs/development/python-modules/cpe/default.nix b/pkgs/development/python-modules/cpe/default.nix
index ab9f127d9340..6e80daf72ecf 100644
--- a/pkgs/development/python-modules/cpe/default.nix
+++ b/pkgs/development/python-modules/cpe/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     description = "Common platform enumeration for python";
     homepage = "https://github.com/nilp0inter/cpe";
     license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index 8f3c59475235..c33eb2743ea0 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -255,10 +255,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/datamodel-code-generator/datamodel-code-generator";
     changelog = "https://github.com/datamodel-code-generator/datamodel-code-generator/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      ilovelinux
-      tochiaha
-    ];
+    maintainers = with lib.maintainers; [ ilovelinux ];
     mainProgram = "datamodel-codegen";
   };
 })
diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
index c3915adc2216..e61bf4b35a55 100644
--- a/pkgs/development/python-modules/free-proxy/default.nix
+++ b/pkgs/development/python-modules/free-proxy/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage rec {
     description = "Free proxy scraper written in python";
     homepage = "https://github.com/jundymek/free-proxy";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
index fa61789aba3c..c619774e7c9b 100644
--- a/pkgs/development/python-modules/genson/default.nix
+++ b/pkgs/development/python-modules/genson/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     description = "GenSON a JSON Schema generator built in Python";
     homepage = "https://github.com/wolverdude/GenSON";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "genson";
   };
 }
diff --git a/pkgs/development/python-modules/huepy/default.nix b/pkgs/development/python-modules/huepy/default.nix
index 541011ea2b50..8892e3ed40e8 100644
--- a/pkgs/development/python-modules/huepy/default.nix
+++ b/pkgs/development/python-modules/huepy/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     description = "Print awesomely in terminals";
     homepage = "https://pypi.org/project/huepy/";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/development/python-modules/ilcli/default.nix b/pkgs/development/python-modules/ilcli/default.nix
index c7cf161a8e38..4c1338bce674 100644
--- a/pkgs/development/python-modules/ilcli/default.nix
+++ b/pkgs/development/python-modules/ilcli/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage {
     description = "I like command-line interfaces";
     homepage = "https://github.com/cloudant/ilcli";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/json2html/default.nix b/pkgs/development/python-modules/json2html/default.nix
index 8a7ef46d7241..ab7dd7e775d4 100644
--- a/pkgs/development/python-modules/json2html/default.nix
+++ b/pkgs/development/python-modules/json2html/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/softvar/json2html";
     changelog = "https://github.com/softvar/json2html/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pcre2-py/default.nix b/pkgs/development/python-modules/pcre2-py/default.nix
index 843d7bf19421..62889f0036b7 100644
--- a/pkgs/development/python-modules/pcre2-py/default.nix
+++ b/pkgs/development/python-modules/pcre2-py/default.nix
@@ -84,6 +84,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/grtetrault/pcre2.py";
     changelog = "https://github.com/grtetrault/pcre2.py/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pip-chill/default.nix b/pkgs/development/python-modules/pip-chill/default.nix
index 313332565413..ae95f8aea9ff 100644
--- a/pkgs/development/python-modules/pip-chill/default.nix
+++ b/pkgs/development/python-modules/pip-chill/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     description = "More relaxed `pip freeze`";
     homepage = "https://github.com/rbanffy/pip-chill";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "pip-chill";
   };
 }
diff --git a/pkgs/development/python-modules/pycompliance/default.nix b/pkgs/development/python-modules/pycompliance/default.nix
index af1d976c0471..c19383834c39 100644
--- a/pkgs/development/python-modules/pycompliance/default.nix
+++ b/pkgs/development/python-modules/pycompliance/default.nix
@@ -28,6 +28,6 @@ buildPythonPackage rec {
     description = "Simply library to represent compliance benchmarks as tree structures";
     homepage = "https://github.com/rhmdnd/pycompliance";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pytest-responses/default.nix b/pkgs/development/python-modules/pytest-responses/default.nix
index f5c7e733cd6e..e31a93d30992 100644
--- a/pkgs/development/python-modules/pytest-responses/default.nix
+++ b/pkgs/development/python-modules/pytest-responses/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/getsentry/pytest-responses";
     changelog = "https://github.com/getsentry/pytest-responses/blob/${version}/CHANGES";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "pytest-reponses";
   };
 }
diff --git a/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix
index 172230d2306d..c4325ebae7bc 100644
--- a/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     description = "Sphinx domain for describing jinja templates";
     homepage = "https://github.com/offlinehacker/sphinxcontrib.jinjadomain";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "sphinxcontrib-jinjadomain";
   };
 }
diff --git a/pkgs/development/python-modules/ssort/default.nix b/pkgs/development/python-modules/ssort/default.nix
index 05fe622fa84f..b6ecc53cc263 100644
--- a/pkgs/development/python-modules/ssort/default.nix
+++ b/pkgs/development/python-modules/ssort/default.nix
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     description = "Automatically sorting python statements within a module";
     homepage = "https://github.com/bwhmather/ssort";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "ssort";
   };
 }
diff --git a/pkgs/servers/sql/postgresql/ext/pg-gvm.nix b/pkgs/servers/sql/postgresql/ext/pg-gvm.nix
index 975911aec289..fb44e8c009b7 100644
--- a/pkgs/servers/sql/postgresql/ext/pg-gvm.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg-gvm.nix
@@ -41,7 +41,7 @@ postgresqlBuildExtension (finalAttrs: {
     homepage = "https://github.com/greenbone/pg-gvm";
     changelog = "https://github.com/greenbone/pg-gvm/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     platforms = postgresql.meta.platforms;
   };
 })
