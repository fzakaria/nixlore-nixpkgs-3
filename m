From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/70] perl-packages.nix: group aliases
Date: Sat, 06 Oct 2018 10:52:15 +0000
Message-ID: <47964.patch.46327afd1c4c@nixpkgs.nixlore.dev>
In-Reply-To: <47964@nixpkgs.nixlore.dev>
References: <47964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47964/commits/46327afd1c4c988b8277566aef4340bf24f581c6
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 48 +++++++++++---------------------
 1 file changed, 16 insertions(+), 32 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b162c2e96140..854e403f0c47 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -407,8 +407,6 @@ let
     };
   };
 
-  AttributeHandlers = null; # part of Perl 5.26
-
   AttributeParamsValidate = buildPerlPackage {
     name = "Attribute-Params-Validate-1.21";
     src = fetchurl {
@@ -709,8 +707,6 @@ let
     };
   };
 
-  base = null; # part of Perl 5.26
-
   BC = buildPerlPackage rec {
     name = "B-C-1.55";
     src = fetchurl {
@@ -2789,8 +2785,6 @@ let
      };
   };
 
-  CPANMeta = null; # part of Perl 5.26
-
   CPANMetaCheck = buildPerlPackage rec {
     name = "CPAN-Meta-Check-0.014";
     src = fetchurl {
@@ -2804,10 +2798,6 @@ let
     };
   };
 
-  CPANMetaRequirements = null; # part of Perl 5.26
-
-  CPANMetaYAML = null; # part of Perl 5.26
-
   CPANPerlReleases = buildPerlPackage rec {
     name = "CPAN-Perl-Releases-3.76";
     src = fetchurl {
@@ -4438,8 +4428,6 @@ let
     };
   };
 
-  DigestMD5 = null; # part of Perl 5.26
-
   DigestMD5File = buildPerlPackage {
     name = "Digest-MD5-File-0.08";
     src = fetchurl {
@@ -8524,8 +8512,6 @@ let
      };
   };
 
-  LocaleMaketext = null; # part of Perl 5.26
-
   LocaleMaketextFuzzy = buildPerlPackage {
     name = "Locale-Maketext-Fuzzy-0.11";
     src = fetchurl {
@@ -9728,8 +9714,6 @@ let
     };
   };
 
-  ModuleLoadConditional = null; # part of Perl 5.26
-
   ModuleManifest = buildPerlPackage {
     name = "Module-Manifest-1.09";
     src = fetchurl {
@@ -9744,8 +9728,6 @@ let
     };
   };
 
-  ModuleMetadata = null; # part of Perl 5.26
-
   ModulePath = buildPerlPackage rec {
     name = "Module-Path-0.19";
     src = fetchurl {
@@ -12093,8 +12075,6 @@ let
     doCheck = false;
   };
 
-  PerlOSType = null; # part of Perl 5.26
-
   PerlTidy = buildPerlPackage rec {
     name = "Perl-Tidy-20180220";
     src = fetchurl {
@@ -12878,8 +12858,6 @@ let
      };
   };
 
-  PodUsage = null; # part of Perl 5.26
-
   PodWeaver = buildPerlPackage rec {
     name = "Pod-Weaver-4.015";
     src = fetchurl {
@@ -14465,10 +14443,6 @@ let
     };
   };
 
-  TermANSIColor = null; # part of Perl 5.26
-
-  TermCap = null; # part of Perl 5.26
-
   TermEncoding = buildPerlPackage {
     name = "Term-Encoding-0.02";
     src = fetchurl {
@@ -16535,8 +16509,6 @@ let
     };
   };
 
-  ThreadSemaphore = null; # part of Perl 5.26
-
   Throwable = buildPerlPackage rec {
     name = "Throwable-0.200013";
     src = fetchurl {
@@ -16950,8 +16922,6 @@ let
     };
   };
 
-  UnicodeNormalize = null; # part of Perl 5.26
-
   UnicodeString = buildPerlPackage rec {
     name = "Unicode-String-2.10";
     src = fetchurl {
@@ -17698,8 +17668,6 @@ let
     };
   };
 
-  XSLoader = null; # part of Perl 5.26
-
   XSObjectMagic = buildPerlPackage rec {
     name = "XS-Object-Magic-0.04";
     src = fetchurl {
@@ -17794,6 +17762,22 @@ let
   DigestSHA = null;
   "if" = null;
   TestSimple = null;
+  AttributeHandlers = null; # part of Perl 5.26
+  base = null; # part of Perl 5.26
+  CPANMeta = null; # part of Perl 5.26
+  CPANMetaRequirements = null; # part of Perl 5.26
+  CPANMetaYAML = null; # part of Perl 5.26
+  DigestMD5 = null; # part of Perl 5.26
+  LocaleMaketext = null; # part of Perl 5.26
+  ModuleLoadConditional = null; # part of Perl 5.26
+  ModuleMetadata = null; # part of Perl 5.26
+  PerlOSType = null; # part of Perl 5.26
+  PodUsage = null; # part of Perl 5.26
+  TermANSIColor = null; # part of Perl 5.26
+  TermCap = null; # part of Perl 5.26
+  ThreadSemaphore = null; # part of Perl 5.26
+  UnicodeNormalize = null; # part of Perl 5.26
+  XSLoader = null; # part of Perl 5.26
 
   ArchiveZip_1_53 = self.ArchiveZip;
   Autobox = self.autobox;
