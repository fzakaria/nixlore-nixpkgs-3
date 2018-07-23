From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] elpa-packages: 2018-07-22
Date: Mon, 23 Jul 2018 11:53:45 +0000
Message-ID: <44007.patch.56df454a07ae@nixpkgs.nixlore.dev>
In-Reply-To: <44007@nixpkgs.nixlore.dev>
References: <44007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44007/commits/56df454a07ae89da3f787b398a7f5baf146ef074
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/elpa-generated.nix    | 210 +++++++++++++++++-
 1 file changed, 201 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/elpa-generated.nix b/pkgs/applications/editors/emacs-modes/elpa-generated.nix
index 9f1ee111c25c..146e4128f7d0 100644
--- a/pkgs/applications/editors/emacs-modes/elpa-generated.nix
+++ b/pkgs/applications/editors/emacs-modes/elpa-generated.nix
@@ -3,6 +3,7 @@
     ace-window = callPackage ({ avy, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "ace-window";
+        ename = "ace-window";
         version = "0.9.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ace-window-0.9.0.el";
@@ -17,6 +18,7 @@
     ack = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "ack";
+        ename = "ack";
         version = "1.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ack-1.5.tar";
@@ -36,6 +38,7 @@
                             , wisi }:
       elpaBuild {
         pname = "ada-mode";
+        ename = "ada-mode";
         version = "5.3.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ada-mode-5.3.1.tar";
@@ -50,6 +53,7 @@
     ada-ref-man = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "ada-ref-man";
+        ename = "ada-ref-man";
         version = "2012.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ada-ref-man-2012.3.tar";
@@ -64,6 +68,7 @@
     adaptive-wrap = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "adaptive-wrap";
+        ename = "adaptive-wrap";
         version = "0.5.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/adaptive-wrap-0.5.2.el";
@@ -78,6 +83,7 @@
     adjust-parens = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "adjust-parens";
+        ename = "adjust-parens";
         version = "3.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/adjust-parens-3.0.tar";
@@ -96,6 +102,7 @@
                                      , lib }:
       elpaBuild {
         pname = "aggressive-indent";
+        ename = "aggressive-indent";
         version = "1.8.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/aggressive-indent-1.8.3.el";
@@ -110,6 +117,7 @@
     ahungry-theme = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "ahungry-theme";
+        ename = "ahungry-theme";
         version = "1.10.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ahungry-theme-1.10.0.tar";
@@ -124,6 +132,7 @@
     all = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "all";
+        ename = "all";
         version = "1.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/all-1.0.el";
@@ -138,6 +147,7 @@
     ampc = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "ampc";
+        ename = "ampc";
         version = "0.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ampc-0.2.el";
@@ -152,6 +162,7 @@
     arbitools = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "arbitools";
+        ename = "arbitools";
         version = "0.95";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/arbitools-0.95.el";
@@ -166,6 +177,7 @@
     ascii-art-to-unicode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "ascii-art-to-unicode";
+        ename = "ascii-art-to-unicode";
         version = "1.12";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ascii-art-to-unicode-1.12.el";
@@ -180,6 +192,7 @@
     async = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "async";
+        ename = "async";
         version = "1.9.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/async-1.9.2.tar";
@@ -194,6 +207,7 @@
     auctex = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "auctex";
+        ename = "auctex";
         version = "12.1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/auctex-12.1.1.tar";
@@ -208,6 +222,7 @@
     aumix-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "aumix-mode";
+        ename = "aumix-mode";
         version = "7";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/aumix-mode-7.el";
@@ -222,6 +237,7 @@
     auto-correct = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "auto-correct";
+        ename = "auto-correct";
         version = "1.1.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/auto-correct-1.1.4.el";
@@ -236,6 +252,7 @@
     auto-overlays = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "auto-overlays";
+        ename = "auto-overlays";
         version = "0.10.9";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/auto-overlays-0.10.9.tar";
@@ -250,6 +267,7 @@
     avy = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "avy";
+        ename = "avy";
         version = "0.4.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/avy-0.4.0.tar";
@@ -264,6 +282,7 @@
     bbdb = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "bbdb";
+        ename = "bbdb";
         version = "3.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/bbdb-3.2.tar";
@@ -278,6 +297,7 @@
     beacon = callPackage ({ elpaBuild, fetchurl, lib, seq }:
       elpaBuild {
         pname = "beacon";
+        ename = "beacon";
         version = "1.3.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/beacon-1.3.3.el";
@@ -292,6 +312,7 @@
     bug-hunter = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib, seq }:
       elpaBuild {
         pname = "bug-hunter";
+        ename = "bug-hunter";
         version = "1.3.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/bug-hunter-1.3.1.el";
@@ -306,6 +327,7 @@
     caps-lock = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "caps-lock";
+        ename = "caps-lock";
         version = "1.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/caps-lock-1.0.el";
@@ -320,6 +342,7 @@
     captain = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "captain";
+        ename = "captain";
         version = "1.0.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/captain-1.0.3.el";
@@ -334,6 +357,7 @@
     chess = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "chess";
+        ename = "chess";
         version = "2.0.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/chess-2.0.4.tar";
@@ -348,6 +372,7 @@
     cl-generic = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "cl-generic";
+        ename = "cl-generic";
         version = "0.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/cl-generic-0.3.el";
@@ -362,6 +387,7 @@
     cl-lib = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "cl-lib";
+        ename = "cl-lib";
         version = "0.6.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/cl-lib-0.6.1.el";
@@ -376,6 +402,7 @@
     cl-print = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "cl-print";
+        ename = "cl-print";
         version = "1.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/cl-print-1.0.el";
@@ -390,6 +417,7 @@
     cobol-mode = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "cobol-mode";
+        ename = "cobol-mode";
         version = "1.0.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/cobol-mode-1.0.0.el";
@@ -404,6 +432,7 @@
     coffee-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "coffee-mode";
+        ename = "coffee-mode";
         version = "0.4.1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/coffee-mode-0.4.1.1.el";
@@ -418,6 +447,7 @@
     compact-docstrings = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "compact-docstrings";
+        ename = "compact-docstrings";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/compact-docstrings-0.1.el";
@@ -432,6 +462,7 @@
     company = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "company";
+        ename = "company";
         version = "0.9.6";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/company-0.9.6.tar";
@@ -446,6 +477,7 @@
     company-ebdb = callPackage ({ company, ebdb, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "company-ebdb";
+        ename = "company-ebdb";
         version = "1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/company-ebdb-1.el";
@@ -464,6 +496,7 @@
                                 , math-symbol-lists }:
       elpaBuild {
         pname = "company-math";
+        ename = "company-math";
         version = "1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/company-math-1.1.tar";
@@ -482,6 +515,7 @@
                                       , lib }:
       elpaBuild {
         pname = "company-statistics";
+        ename = "company-statistics";
         version = "0.2.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/company-statistics-0.2.3.tar";
@@ -496,6 +530,7 @@
     context-coloring = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "context-coloring";
+        ename = "context-coloring";
         version = "8.1.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/context-coloring-8.1.0.tar";
@@ -510,6 +545,7 @@
     counsel-ebdb = callPackage ({ ebdb, elpaBuild, fetchurl, ivy, lib }:
       elpaBuild {
         pname = "counsel-ebdb";
+        ename = "counsel-ebdb";
         version = "1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/counsel-ebdb-1.el";
@@ -524,6 +560,7 @@
     crisp = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "crisp";
+        ename = "crisp";
         version = "1.3.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/crisp-1.3.4.el";
@@ -538,6 +575,7 @@
     csv-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "csv-mode";
+        ename = "csv-mode";
         version = "1.7";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/csv-mode-1.7.el";
@@ -552,6 +590,7 @@
     cycle-quotes = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "cycle-quotes";
+        ename = "cycle-quotes";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/cycle-quotes-0.1.tar";
@@ -566,6 +605,7 @@
     darkroom = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "darkroom";
+        ename = "darkroom";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/darkroom-0.1.el";
@@ -580,6 +620,7 @@
     dash = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "dash";
+        ename = "dash";
         version = "2.12.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/dash-2.12.0.tar";
@@ -594,6 +635,7 @@
     dbus-codegen = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "dbus-codegen";
+        ename = "dbus-codegen";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/dbus-codegen-0.1.el";
@@ -612,6 +654,7 @@
                            , soap-client }:
       elpaBuild {
         pname = "debbugs";
+        ename = "debbugs";
         version = "0.15";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/debbugs-0.15.tar";
@@ -626,6 +669,7 @@
     delight = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "delight";
+        ename = "delight";
         version = "1.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/delight-1.5.el";
@@ -640,6 +684,7 @@
     dict-tree = callPackage ({ elpaBuild, fetchurl, heap, lib, tNFA, trie }:
       elpaBuild {
         pname = "dict-tree";
+        ename = "dict-tree";
         version = "0.14";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/dict-tree-0.14.el";
@@ -654,6 +699,7 @@
     diff-hl = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "diff-hl";
+        ename = "diff-hl";
         version = "1.8.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/diff-hl-1.8.4.tar";
@@ -668,6 +714,7 @@
     diffview = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "diffview";
+        ename = "diffview";
         version = "1.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/diffview-1.0.el";
@@ -682,6 +729,7 @@
     dired-du = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "dired-du";
+        ename = "dired-du";
         version = "0.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/dired-du-0.5.tar";
@@ -696,6 +744,7 @@
     dismal = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "dismal";
+        ename = "dismal";
         version = "1.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/dismal-1.5.tar";
@@ -710,6 +759,7 @@
     djvu = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "djvu";
+        ename = "djvu";
         version = "0.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/djvu-0.5.el";
@@ -724,6 +774,7 @@
     docbook = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "docbook";
+        ename = "docbook";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/docbook-0.1.el";
@@ -738,6 +789,7 @@
     dts-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "dts-mode";
+        ename = "dts-mode";
         version = "0.1.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/dts-mode-0.1.0.el";
@@ -752,6 +804,7 @@
     easy-kill = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "easy-kill";
+        ename = "easy-kill";
         version = "0.9.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/easy-kill-0.9.3.tar";
@@ -766,6 +819,7 @@
     ebdb = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib, seq }:
       elpaBuild {
         pname = "ebdb";
+        ename = "ebdb";
         version = "0.5.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ebdb-0.5.4.tar";
@@ -780,6 +834,7 @@
     ebdb-gnorb = callPackage ({ ebdb, elpaBuild, fetchurl, gnorb, lib }:
       elpaBuild {
         pname = "ebdb-gnorb";
+        ename = "ebdb-gnorb";
         version = "1.0.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ebdb-gnorb-1.0.2.el";
@@ -794,6 +849,7 @@
     ebdb-i18n-chn = callPackage ({ ebdb, elpaBuild, fetchurl, lib, pyim }:
       elpaBuild {
         pname = "ebdb-i18n-chn";
+        ename = "ebdb-i18n-chn";
         version = "1.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ebdb-i18n-chn-1.2.el";
@@ -808,6 +864,7 @@
     ediprolog = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "ediprolog";
+        ename = "ediprolog";
         version = "1.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ediprolog-1.2.el";
@@ -822,6 +879,7 @@
     eglot = callPackage ({ elpaBuild, emacs, fetchurl, jsonrpc, lib }:
       elpaBuild {
         pname = "eglot";
+        ename = "eglot";
         version = "1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/eglot-1.1.tar";
@@ -841,10 +899,11 @@
                              , stream }:
       elpaBuild {
         pname = "el-search";
-        version = "1.7.2";
+        ename = "el-search";
+        version = "1.7.3";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/el-search-1.7.2.tar";
-          sha256 = "17frf7alnwvjd0dn0xd7g95nfq8nb2x9lqady0bv3ngr7c2ls5r6";
+          url = "https://elpa.gnu.org/packages/el-search-1.7.3.tar";
+          sha256 = "0nxjgi027mjjn53nm9ara4nyr7kyqjawsmfaygsxqjv0mbykjmd1";
         };
         packageRequires = [ cl-print emacs stream ];
         meta = {
@@ -855,6 +914,7 @@
     eldoc-eval = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "eldoc-eval";
+        ename = "eldoc-eval";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/eldoc-eval-0.1.el";
@@ -869,6 +929,7 @@
     electric-spacing = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "electric-spacing";
+        ename = "electric-spacing";
         version = "5.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/electric-spacing-5.0.el";
@@ -883,6 +944,7 @@
     enwc = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "enwc";
+        ename = "enwc";
         version = "2.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/enwc-2.0.tar";
@@ -897,6 +959,7 @@
     epoch-view = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "epoch-view";
+        ename = "epoch-view";
         version = "0.0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/epoch-view-0.0.1.el";
@@ -915,6 +978,7 @@
                                   , undo-tree }:
       elpaBuild {
         pname = "ergoemacs-mode";
+        ename = "ergoemacs-mode";
         version = "5.14.7.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ergoemacs-mode-5.14.7.3.tar";
@@ -935,6 +999,7 @@
                                , url-http-ntlm }:
       elpaBuild {
         pname = "excorporate";
+        ename = "excorporate";
         version = "0.7.6";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/excorporate-0.7.6.tar";
@@ -949,10 +1014,11 @@
     exwm = callPackage ({ elpaBuild, fetchurl, lib, xelb }:
       elpaBuild {
         pname = "exwm";
-        version = "0.18";
+        ename = "exwm";
+        version = "0.19";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/exwm-0.18.tar";
-          sha256 = "1shz5bf4v4gg3arjaaldics5qkg3aiiaf3ngys8lb6qyxhcpvh6q";
+          url = "https://elpa.gnu.org/packages/exwm-0.19.tar";
+          sha256 = "11xd2w4h3zdwkdxypvmcz8s7q72cn76lfr9js77jbizyj6b04lr0";
         };
         packageRequires = [ xelb ];
         meta = {
@@ -963,6 +1029,7 @@
     f90-interface-browser = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "f90-interface-browser";
+        ename = "f90-interface-browser";
         version = "1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/f90-interface-browser-1.1.el";
@@ -977,6 +1044,7 @@
     filladapt = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "filladapt";
+        ename = "filladapt";
         version = "2.12.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/filladapt-2.12.2.el";
@@ -991,6 +1059,7 @@
     flylisp = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "flylisp";
+        ename = "flylisp";
         version = "0.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/flylisp-0.2.el";
@@ -1005,6 +1074,7 @@
     frame-tabs = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "frame-tabs";
+        ename = "frame-tabs";
         version = "1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/frame-tabs-1.1.el";
@@ -1019,6 +1089,7 @@
     fsm = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "fsm";
+        ename = "fsm";
         version = "0.2.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/fsm-0.2.1.el";
@@ -1033,6 +1104,7 @@
     ggtags = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "ggtags";
+        ename = "ggtags";
         version = "0.8.12";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ggtags-0.8.12.el";
@@ -1047,6 +1119,7 @@
     gited = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "gited";
+        ename = "gited";
         version = "0.5.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/gited-0.5.3.tar";
@@ -1061,6 +1134,7 @@
     gle-mode = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "gle-mode";
+        ename = "gle-mode";
         version = "1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/gle-mode-1.1.el";
@@ -1075,6 +1149,7 @@
     gnome-c-style = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "gnome-c-style";
+        ename = "gnome-c-style";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/gnome-c-style-0.1.tar";
@@ -1089,6 +1164,7 @@
     gnorb = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "gnorb";
+        ename = "gnorb";
         version = "1.5.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/gnorb-1.5.5.tar";
@@ -1108,6 +1184,7 @@
                          , xpm }:
       elpaBuild {
         pname = "gnugo";
+        ename = "gnugo";
         version = "3.1.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/gnugo-3.1.0.tar";
@@ -1122,6 +1199,7 @@
     heap = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "heap";
+        ename = "heap";
         version = "0.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/heap-0.5.el";
@@ -1136,6 +1214,7 @@
     helm-ebdb = callPackage ({ ebdb, elpaBuild, fetchurl, helm, lib }:
       elpaBuild {
         pname = "helm-ebdb";
+        ename = "helm-ebdb";
         version = "1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/helm-ebdb-1.el";
@@ -1152,6 +1231,7 @@
                                               , lib }:
       elpaBuild {
         pname = "highlight-escape-sequences";
+        ename = "highlight-escape-sequences";
         version = "0.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/highlight-escape-sequences-0.3.el";
@@ -1166,6 +1246,7 @@
     hook-helpers = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "hook-helpers";
+        ename = "hook-helpers";
         version = "1.1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/hook-helpers-1.1.1.tar";
@@ -1180,6 +1261,7 @@
     html5-schema = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "html5-schema";
+        ename = "html5-schema";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/html5-schema-0.1.tar";
@@ -1194,6 +1276,7 @@
     hydra = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "hydra";
+        ename = "hydra";
         version = "0.14.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/hydra-0.14.0.tar";
@@ -1208,6 +1291,7 @@
     hyperbole = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "hyperbole";
+        ename = "hyperbole";
         version = "7.0.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/hyperbole-7.0.2.tar";
@@ -1222,6 +1306,7 @@
     ioccur = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "ioccur";
+        ename = "ioccur";
         version = "2.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ioccur-2.4.el";
@@ -1236,6 +1321,7 @@
     iterators = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "iterators";
+        ename = "iterators";
         version = "0.1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/iterators-0.1.1.el";
@@ -1250,6 +1336,7 @@
     ivy = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "ivy";
+        ename = "ivy";
         version = "0.10.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ivy-0.10.0.tar";
@@ -1264,6 +1351,7 @@
     javaimp = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "javaimp";
+        ename = "javaimp";
         version = "0.6";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/javaimp-0.6.tar";
@@ -1278,6 +1366,7 @@
     jgraph-mode = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "jgraph-mode";
+        ename = "jgraph-mode";
         version = "1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/jgraph-mode-1.1.el";
@@ -1292,6 +1381,7 @@
     js2-mode = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "js2-mode";
+        ename = "js2-mode";
         version = "20180301";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/js2-mode-20180301.tar";
@@ -1306,6 +1396,7 @@
     json-mode = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "json-mode";
+        ename = "json-mode";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/json-mode-0.1.el";
@@ -1320,6 +1411,7 @@
     jsonrpc = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "jsonrpc";
+        ename = "jsonrpc";
         version = "1.0.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/jsonrpc-1.0.0.el";
@@ -1334,6 +1426,7 @@
     jumpc = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "jumpc";
+        ename = "jumpc";
         version = "3.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/jumpc-3.0.el";
@@ -1348,6 +1441,7 @@
     kmb = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "kmb";
+        ename = "kmb";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/kmb-0.1.el";
@@ -1362,6 +1456,7 @@
     landmark = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "landmark";
+        ename = "landmark";
         version = "1.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/landmark-1.0.el";
@@ -1376,6 +1471,7 @@
     let-alist = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "let-alist";
+        ename = "let-alist";
         version = "1.0.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/let-alist-1.0.5.el";
@@ -1390,6 +1486,7 @@
     lex = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "lex";
+        ename = "lex";
         version = "1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/lex-1.1.tar";
@@ -1404,6 +1501,7 @@
     lmc = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "lmc";
+        ename = "lmc";
         version = "1.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/lmc-1.4.el";
@@ -1418,6 +1516,7 @@
     load-dir = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "load-dir";
+        ename = "load-dir";
         version = "0.0.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/load-dir-0.0.5.el";
@@ -1432,6 +1531,7 @@
     load-relative = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "load-relative";
+        ename = "load-relative";
         version = "1.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/load-relative-1.3.el";
@@ -1446,6 +1546,7 @@
     loc-changes = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "loc-changes";
+        ename = "loc-changes";
         version = "1.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/loc-changes-1.2.el";
@@ -1460,6 +1561,7 @@
     loccur = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "loccur";
+        ename = "loccur";
         version = "1.2.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/loccur-1.2.3.el";
@@ -1474,6 +1576,7 @@
     markchars = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "markchars";
+        ename = "markchars";
         version = "0.2.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/markchars-0.2.0.el";
@@ -1488,6 +1591,7 @@
     math-symbol-lists = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "math-symbol-lists";
+        ename = "math-symbol-lists";
         version = "1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/math-symbol-lists-1.1.tar";
@@ -1502,6 +1606,7 @@
     memory-usage = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "memory-usage";
+        ename = "memory-usage";
         version = "0.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/memory-usage-0.2.el";
@@ -1516,6 +1621,7 @@
     metar = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "metar";
+        ename = "metar";
         version = "0.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/metar-0.3.el";
@@ -1530,6 +1636,7 @@
     midi-kbd = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "midi-kbd";
+        ename = "midi-kbd";
         version = "0.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/midi-kbd-0.2.el";
@@ -1544,6 +1651,7 @@
     mines = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "mines";
+        ename = "mines";
         version = "1.6";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/mines-1.6.tar";
@@ -1558,6 +1666,7 @@
     minibuffer-line = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "minibuffer-line";
+        ename = "minibuffer-line";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/minibuffer-line-0.1.el";
@@ -1572,6 +1681,7 @@
     minimap = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "minimap";
+        ename = "minimap";
         version = "1.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/minimap-1.2.el";
@@ -1586,6 +1696,7 @@
     mmm-mode = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "mmm-mode";
+        ename = "mmm-mode";
         version = "0.5.7";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/mmm-mode-0.5.7.tar";
@@ -1600,6 +1711,7 @@
     multishell = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "multishell";
+        ename = "multishell";
         version = "1.1.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/multishell-1.1.5.tar";
@@ -1614,6 +1726,7 @@
     muse = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "muse";
+        ename = "muse";
         version = "3.20.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/muse-3.20.2.tar";
@@ -1628,6 +1741,7 @@
     myers = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "myers";
+        ename = "myers";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/myers-0.1.el";
@@ -1642,6 +1756,7 @@
     nameless = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "nameless";
+        ename = "nameless";
         version = "1.0.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/nameless-1.0.2.el";
@@ -1656,6 +1771,7 @@
     names = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "names";
+        ename = "names";
         version = "20151201.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/names-20151201.0.tar";
@@ -1674,6 +1790,7 @@
                               , lib }:
       elpaBuild {
         pname = "nhexl-mode";
+        ename = "nhexl-mode";
         version = "0.9";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/nhexl-mode-0.9.el";
@@ -1688,6 +1805,7 @@
     nlinum = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "nlinum";
+        ename = "nlinum";
         version = "1.8.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/nlinum-1.8.1.el";
@@ -1702,6 +1820,7 @@
     notes-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "notes-mode";
+        ename = "notes-mode";
         version = "1.30";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/notes-mode-1.30.tar";
@@ -1716,6 +1835,7 @@
     ntlm = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "ntlm";
+        ename = "ntlm";
         version = "2.1.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ntlm-2.1.0.el";
@@ -1730,6 +1850,7 @@
     num3-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "num3-mode";
+        ename = "num3-mode";
         version = "1.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/num3-mode-1.3.el";
@@ -1744,6 +1865,7 @@
     oauth2 = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "oauth2";
+        ename = "oauth2";
         version = "0.11";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/oauth2-0.11.el";
@@ -1758,6 +1880,7 @@
     omn-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "omn-mode";
+        ename = "omn-mode";
         version = "1.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/omn-mode-1.2.el";
@@ -1772,6 +1895,7 @@
     on-screen = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "on-screen";
+        ename = "on-screen";
         version = "1.3.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/on-screen-1.3.2.el";
@@ -1786,6 +1910,7 @@
     org = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "org";
+        ename = "org";
         version = "9.1.13";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/org-9.1.13.tar";
@@ -1800,6 +1925,7 @@
     orgalist = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "orgalist";
+        ename = "orgalist";
         version = "1.8";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/orgalist-1.8.el";
@@ -1814,6 +1940,7 @@
     osc = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "osc";
+        ename = "osc";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/osc-0.1.el";
@@ -1828,6 +1955,7 @@
     other-frame-window = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "other-frame-window";
+        ename = "other-frame-window";
         version = "1.0.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/other-frame-window-1.0.4.el";
@@ -1842,6 +1970,7 @@
     pabbrev = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "pabbrev";
+        ename = "pabbrev";
         version = "4.2.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/pabbrev-4.2.1.el";
@@ -1856,6 +1985,7 @@
     paced = callPackage ({ async, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "paced";
+        ename = "paced";
         version = "1.1.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/paced-1.1.3.tar";
@@ -1870,6 +2000,7 @@
     parsec = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "parsec";
+        ename = "parsec";
         version = "0.1.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/parsec-0.1.3.tar";
@@ -1884,6 +2015,7 @@
     pinentry = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "pinentry";
+        ename = "pinentry";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/pinentry-0.1.el";
@@ -1898,6 +2030,7 @@
     poker = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "poker";
+        ename = "poker";
         version = "0.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/poker-0.2.el";
@@ -1912,6 +2045,7 @@
     posframe = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "posframe";
+        ename = "posframe";
         version = "0.3.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/posframe-0.3.0.el";
@@ -1926,6 +2060,7 @@
     psgml = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "psgml";
+        ename = "psgml";
         version = "1.3.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/psgml-1.3.4.tar";
@@ -1940,6 +2075,7 @@
     python = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "python";
+        ename = "python";
         version = "0.26.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/python-0.26.1.el";
@@ -1954,6 +2090,7 @@
     quarter-plane = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "quarter-plane";
+        ename = "quarter-plane";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/quarter-plane-0.1.el";
@@ -1968,6 +2105,7 @@
     queue = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "queue";
+        ename = "queue";
         version = "0.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/queue-0.2.el";
@@ -1982,6 +2120,7 @@
     rainbow-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "rainbow-mode";
+        ename = "rainbow-mode";
         version = "1.0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/rainbow-mode-1.0.1.el";
@@ -1996,6 +2135,7 @@
     rbit = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "rbit";
+        ename = "rbit";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/rbit-0.1.el";
@@ -2010,6 +2150,7 @@
     rcirc-color = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "rcirc-color";
+        ename = "rcirc-color";
         version = "0.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/rcirc-color-0.3.el";
@@ -2024,6 +2165,7 @@
     rcirc-menu = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "rcirc-menu";
+        ename = "rcirc-menu";
         version = "1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/rcirc-menu-1.1.el";
@@ -2045,6 +2187,7 @@
                            , test-simple }:
       elpaBuild {
         pname = "realgud";
+        ename = "realgud";
         version = "1.4.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/realgud-1.4.5.tar";
@@ -2065,6 +2208,7 @@
     register-list = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "register-list";
+        ename = "register-list";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/register-list-0.1.el";
@@ -2079,6 +2223,7 @@
     rich-minority = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "rich-minority";
+        ename = "rich-minority";
         version = "1.0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/rich-minority-1.0.1.el";
@@ -2093,6 +2238,7 @@
     rnc-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "rnc-mode";
+        ename = "rnc-mode";
         version = "0.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/rnc-mode-0.2.el";
@@ -2112,6 +2258,7 @@
                          , lib }:
       elpaBuild {
         pname = "rudel";
+        ename = "rudel";
         version = "0.3.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/rudel-0.3.1.tar";
@@ -2126,6 +2273,7 @@
     scroll-restore = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "scroll-restore";
+        ename = "scroll-restore";
         version = "1.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/scroll-restore-1.0.el";
@@ -2140,6 +2288,7 @@
     sed-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "sed-mode";
+        ename = "sed-mode";
         version = "1.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/sed-mode-1.0.el";
@@ -2154,6 +2303,7 @@
     seq = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "seq";
+        ename = "seq";
         version = "2.20";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/seq-2.20.tar";
@@ -2168,6 +2318,7 @@
     shen-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "shen-mode";
+        ename = "shen-mode";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/shen-mode-0.1.tar";
@@ -2182,6 +2333,7 @@
     sisu-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "sisu-mode";
+        ename = "sisu-mode";
         version = "7.1.8";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/sisu-mode-7.1.8.el";
@@ -2196,6 +2348,7 @@
     smart-yank = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "smart-yank";
+        ename = "smart-yank";
         version = "0.1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/smart-yank-0.1.1.el";
@@ -2210,6 +2363,7 @@
     sml-mode = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "sml-mode";
+        ename = "sml-mode";
         version = "6.8";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/sml-mode-6.8.el";
@@ -2224,6 +2378,7 @@
     soap-client = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "soap-client";
+        ename = "soap-client";
         version = "3.1.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/soap-client-3.1.4.tar";
@@ -2238,6 +2393,7 @@
     sokoban = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "sokoban";
+        ename = "sokoban";
         version = "1.4.6";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/sokoban-1.4.6.tar";
@@ -2252,6 +2408,7 @@
     sotlisp = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "sotlisp";
+        ename = "sotlisp";
         version = "1.6.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/sotlisp-1.6.2.el";
@@ -2266,6 +2423,7 @@
     spinner = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "spinner";
+        ename = "spinner";
         version = "1.7.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/spinner-1.7.3.el";
@@ -2280,6 +2438,7 @@
     sql-indent = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "sql-indent";
+        ename = "sql-indent";
         version = "1.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/sql-indent-1.2.tar";
@@ -2294,6 +2453,7 @@
     stream = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "stream";
+        ename = "stream";
         version = "2.2.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/stream-2.2.4.tar";
@@ -2308,6 +2468,7 @@
     svg = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "svg";
+        ename = "svg";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/svg-0.1.el";
@@ -2322,6 +2483,7 @@
     svg-clock = callPackage ({ elpaBuild, emacs, fetchurl, lib, svg }:
       elpaBuild {
         pname = "svg-clock";
+        ename = "svg-clock";
         version = "1.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/svg-clock-1.0.el";
@@ -2336,6 +2498,7 @@
     tNFA = callPackage ({ elpaBuild, fetchurl, lib, queue }:
       elpaBuild {
         pname = "tNFA";
+        ename = "tNFA";
         version = "0.1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/tNFA-0.1.1.el";
@@ -2350,6 +2513,7 @@
     temp-buffer-browse = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "temp-buffer-browse";
+        ename = "temp-buffer-browse";
         version = "1.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/temp-buffer-browse-1.5.el";
@@ -2364,6 +2528,7 @@
     test-simple = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "test-simple";
+        ename = "test-simple";
         version = "1.3.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/test-simple-1.3.0.el";
@@ -2378,6 +2543,7 @@
     timerfunctions = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "timerfunctions";
+        ename = "timerfunctions";
         version = "1.4.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/timerfunctions-1.4.2.el";
@@ -2392,6 +2558,7 @@
     tiny = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "tiny";
+        ename = "tiny";
         version = "0.2.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/tiny-0.2.1.tar";
@@ -2406,6 +2573,7 @@
     tramp-theme = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "tramp-theme";
+        ename = "tramp-theme";
         version = "0.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/tramp-theme-0.2.el";
@@ -2420,6 +2588,7 @@
     transcribe = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "transcribe";
+        ename = "transcribe";
         version = "1.5.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/transcribe-1.5.2.el";
@@ -2434,6 +2603,7 @@
     trie = callPackage ({ elpaBuild, fetchurl, heap, lib, tNFA }:
       elpaBuild {
         pname = "trie";
+        ename = "trie";
         version = "0.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/trie-0.4.el";
@@ -2448,6 +2618,7 @@
     undo-tree = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "undo-tree";
+        ename = "undo-tree";
         version = "0.6.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/undo-tree-0.6.5.el";
@@ -2462,6 +2633,7 @@
     uni-confusables = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "uni-confusables";
+        ename = "uni-confusables";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/uni-confusables-0.1.tar";
@@ -2480,6 +2652,7 @@
                                  , ntlm ? null }:
       elpaBuild {
         pname = "url-http-ntlm";
+        ename = "url-http-ntlm";
         version = "2.0.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/url-http-ntlm-2.0.4.el";
@@ -2499,6 +2672,7 @@
                             , seq }:
       elpaBuild {
         pname = "validate";
+        ename = "validate";
         version = "1.0.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/validate-1.0.4.el";
@@ -2513,6 +2687,7 @@
     vdiff = callPackage ({ elpaBuild, emacs, fetchurl, hydra, lib }:
       elpaBuild {
         pname = "vdiff";
+        ename = "vdiff";
         version = "0.2.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/vdiff-0.2.3.el";
@@ -2527,6 +2702,7 @@
     vigenere = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "vigenere";
+        ename = "vigenere";
         version = "1.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/vigenere-1.0.el";
@@ -2541,6 +2717,7 @@
     vlf = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "vlf";
+        ename = "vlf";
         version = "1.7.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/vlf-1.7.1.tar";
@@ -2555,6 +2732,7 @@
     w3 = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "w3";
+        ename = "w3";
         version = "4.0.49";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/w3-4.0.49.tar";
@@ -2569,6 +2747,7 @@
     wcheck-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "wcheck-mode";
+        ename = "wcheck-mode";
         version = "2016.1.30";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/wcheck-mode-2016.1.30.el";
@@ -2583,6 +2762,7 @@
     wconf = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "wconf";
+        ename = "wconf";
         version = "0.2.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/wconf-0.2.1.el";
@@ -2597,6 +2777,7 @@
     web-server = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "web-server";
+        ename = "web-server";
         version = "0.1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/web-server-0.1.1.tar";
@@ -2611,6 +2792,7 @@
     websocket = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "websocket";
+        ename = "websocket";
         version = "1.8";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/websocket-1.8.tar";
@@ -2625,6 +2807,7 @@
     which-key = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "which-key";
+        ename = "which-key";
         version = "3.3.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/which-key-3.3.0.tar";
@@ -2639,6 +2822,7 @@
     windresize = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "windresize";
+        ename = "windresize";
         version = "0.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/windresize-0.1.el";
@@ -2653,6 +2837,7 @@
     wisi = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "wisi";
+        ename = "wisi";
         version = "1.1.6";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/wisi-1.1.6.tar";
@@ -2667,6 +2852,7 @@
     wpuzzle = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "wpuzzle";
+        ename = "wpuzzle";
         version = "1.1";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/wpuzzle-1.1.el";
@@ -2681,6 +2867,7 @@
     xclip = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "xclip";
+        ename = "xclip";
         version = "1.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/xclip-1.4.el";
@@ -2695,10 +2882,11 @@
     xelb = callPackage ({ cl-generic, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "xelb";
-        version = "0.14";
+        ename = "xelb";
+        version = "0.15";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/xelb-0.14.tar";
-          sha256 = "09flnbjy9ck784kprz036rwg9qk45hpv0w5hz3pz3zhwyk57fv74";
+          url = "https://elpa.gnu.org/packages/xelb-0.15.tar";
+          sha256 = "031rvgprsqhf344p9wsczr50vj2qcpwdmhxi80jdbrsm7wyxf3qz";
         };
         packageRequires = [ cl-generic emacs ];
         meta = {
@@ -2709,6 +2897,7 @@
     xpm = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "xpm";
+        ename = "xpm";
         version = "1.0.4";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/xpm-1.0.4.tar";
@@ -2723,6 +2912,7 @@
     yasnippet = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "yasnippet";
+        ename = "yasnippet";
         version = "0.13.0";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/yasnippet-0.13.0.tar";
@@ -2740,6 +2930,7 @@
                                               , yasnippet }:
       elpaBuild {
         pname = "yasnippet-classic-snippets";
+        ename = "yasnippet-classic-snippets";
         version = "1.0.2";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/yasnippet-classic-snippets-1.0.2.tar";
@@ -2754,6 +2945,7 @@
     ztree = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "ztree";
+        ename = "ztree";
         version = "1.0.5";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/ztree-1.0.5.tar";
