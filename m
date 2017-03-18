From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] Add some more deps
Date: Sat, 18 Mar 2017 12:10:07 +0000
Message-ID: <24008.patch.19ebbde4729a@nixpkgs.nixlore.dev>
In-Reply-To: <24008@nixpkgs.nixlore.dev>
References: <24008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24008/commits/19ebbde4729aa00bf4db6ed94dce3b66e969a4fb
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/slimserver/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
index c487aa2046b5..faaa7118a2cd 100644
--- a/pkgs/servers/slimserver/default.nix
+++ b/pkgs/servers/slimserver/default.nix
@@ -19,6 +19,7 @@ buildPerlPackage rec {
     perlPackages.AudioScan
     perlPackages.CarpClan
     perlPackages.CGI
+    perlPackages.DataDump
     perlPackages.DataURIEncode
     perlPackages.DBDSQLite
     perlPackages.DBI
@@ -27,11 +28,13 @@ buildPerlPackage rec {
     perlPackages.EV
     perlPackages.ExporterLite
     perlPackages.FileBOM
+    perlPackages.FileCopyRecursive
     perlPackages.FileNext
     perlPackages.FileSlurp
     perlPackages.FileWhich
     perlPackages.HTMLParser
     perlPackages.HTTPCookies
+    perlPackages.HTTPDaemon
     perlPackages.HTTPMessage
     perlPackages.ImageScale
     perlPackages.IOSocketSSL
@@ -47,6 +50,8 @@ buildPerlPackage rec {
     perlPackages.TieRegexpHash
     perlPackages.TimeDate
     perlPackages.URI
+    perlPackages.URIFind
+    perlPackages.UUIDTiny
     perlPackages.XMLParser
     perlPackages.XMLSimple
     perlPackages.YAMLLibYAML
