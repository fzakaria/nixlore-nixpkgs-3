From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/54] vimPlugins: update on 2026-12-21
Date: Mon, 21 Dec 2026 11:44:57 +0000
Message-ID: <605465.patch.06d44b6f94db@nixpkgs.nixlore.dev>
In-Reply-To: <605465@nixpkgs.nixlore.dev>
References: <605465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605465/commits/06d44b6f94db45c296b98421a2cd8a7710485f8d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 172 +++++++++---------
 1 file changed, 86 insertions(+), 86 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 107fb70888c1..a30bab1ecfe7 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-12-16";
+    version = "0-unstable-2026-12-18";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "0cb3bd8fb50772b568e1bb175e893ebf77571876";
-      hash = "sha256-DrWJxxE69WlrzcbAAslM0jzCTzF6H6L4G36hFeuCGW8=";
+      rev = "1d0f91de33e3c508cd872129332704a4201d262c";
+      hash = "sha256-hzy/23FE5vBEibJuqgEPRfxGsDXIyE+/1MM78/0zofA=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -883,12 +883,12 @@ final: prev: {
 
   ale = buildVimPlugin {
     pname = "ale";
-    version = "4.0.0-unstable-2026-12-14";
+    version = "4.0.0-unstable-2026-12-20";
     src = fetchFromGitHub {
       owner = "dense-analysis";
       repo = "ale";
-      rev = "c24fae30534c18d5e062a2ab56306c633cba09d2";
-      hash = "sha256-dRH3QsEY73D5A8Q6ua7T1WBnRUkeKoWvx87gaR43ajM=";
+      rev = "19c7c28dc8bad3e6077f78443081e708b1bb7910";
+      hash = "sha256-k7ArzwXysQs8TC52IID1k5IPErqs17Q4XNzV00j4X7o=";
     };
     meta.homepage = "https://github.com/dense-analysis/ale/";
     meta.license = getLicenseFromSpdxId "BSD-2-Clause";
@@ -1835,12 +1835,12 @@ final: prev: {
 
   blink-calc = buildVimPlugin {
     pname = "blink-calc";
-    version = "0-unstable-2026-06-22";
+    version = "0-unstable-2026-12-20";
     src = fetchFromGitHub {
       owner = "joelazar";
       repo = "blink-calc";
-      rev = "1b75c20cbb21c95bf08694eed605fa0bdbbe5ca2";
-      hash = "sha256-hWPRXBIQ2uaoWNSXFQ1OGcWLbfE9nCmX/Q6Zs5JCjqE=";
+      rev = "0b138cba2e11959f6511f3dbe59de2946497fbad";
+      hash = "sha256-29Q+u/5hk3KlpGdcz97Bu3u/oTbNgUiy1+LSn/sD4OQ=";
     };
     meta.homepage = "https://github.com/joelazar/blink-calc/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -3555,12 +3555,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-12-11";
+    version = "0.0.82-unstable-2026-12-17";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "5f73f170e3954705abf4b943cca3ef79965af76d";
-      hash = "sha256-vismyjOZANjuTc+tFJfJ1BbLWkiPDxPfPIJDooZBxik=";
+      rev = "6330c53bd77a855eecac720bee39093b71dafbe3";
+      hash = "sha256-4PTgJGFHhaZzTr7reaoK7Lj0rkrcPy9HRrw1Fq9NVdk=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4340,12 +4340,12 @@ final: prev: {
 
   crates-nvim = buildVimPlugin {
     pname = "crates.nvim";
-    version = "0.7.1-unstable-2026-09-12";
+    version = "0.7.1-unstable-2026-12-20";
     src = fetchFromGitHub {
       owner = "saecki";
       repo = "crates.nvim";
-      rev = "7039bc1d130e424232a7aa64ceddb170a154ff5b";
-      hash = "sha256-yZ9+R+T5LytIldgVgzIuVSurjN23R0mYsQsES7srFRw=";
+      rev = "c5c50753e2b067b0a78eb96e6b3abccd960f7b8d";
+      hash = "sha256-Eb6/iSZR7aj7rtwebkESiyjPAVl4fRvEDQDxLcoQGBg=";
     };
     meta.homepage = "https://github.com/saecki/crates.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4396,12 +4396,12 @@ final: prev: {
 
   csv-vim = buildVimPlugin {
     pname = "csv.vim";
-    version = "0-unstable-2026-12-03";
+    version = "0-unstable-2026-12-17";
     src = fetchFromGitHub {
       owner = "chrisbra";
       repo = "csv.vim";
-      rev = "2c5e9352f1130b28309800dc3bcf3cbd55c22d54";
-      hash = "sha256-bO2bBT4Amqn2c0fMXqssHaMtffU/UyO6zL0o2see3uc=";
+      rev = "0b3f82afd99979301acfc7a8dc8eeeff54dedf18";
+      hash = "sha256-zMlWmEhCqqk/xzg4iWk81EYh0YKcErANgrIXQpD1v/A=";
     };
     meta.homepage = "https://github.com/chrisbra/csv.vim/";
     meta.license = getLicenseFromSpdxId "Vim";
@@ -4522,12 +4522,12 @@ final: prev: {
 
   d2-vim = buildVimPlugin {
     pname = "d2-vim";
-    version = "0-unstable-2026-12-01";
+    version = "0-unstable-2026-12-20";
     src = fetchFromGitHub {
       owner = "d2lang";
       repo = "d2-vim";
-      rev = "a11827c6100d9d2f7419877433e0d49a1f27ba6d";
-      hash = "sha256-m+7Agah+jz1FqhJLW3f93BtOTBOG+1Vv0cxN+KZaCZU=";
+      rev = "61c77605c20065c2b6fbd4021a55f9d8b326aee4";
+      hash = "sha256-NnDeI4NdecsdTCFpWkwcBRKiAs32oMg1jUnZINaT3cA=";
     };
     meta.homepage = "https://github.com/d2lang/d2-vim/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";
@@ -5574,12 +5574,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "0-unstable-2026-12-12";
+    version = "0-unstable-2026-12-20";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "026108caa2ab3557dc7137709d2f1d3e1d4b1595";
-      hash = "sha256-h/47Y9RWkNZqZEI9eMVqzWbCnvIZmCoOsURx4TIJU9o=";
+      rev = "a62b29754817e0135a2765e9baf0ce5e55ab0b7e";
+      hash = "sha256-ZWC7G2jPJD0nKZMRMC0VH8fGWCojN2BJ3MNTlZWuW/o=";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5884,11 +5884,11 @@ final: prev: {
 
   evergarden-nvim = buildVimPlugin {
     pname = "evergarden-nvim";
-    version = "0-unstable-2026-12-08";
+    version = "0-unstable-2026-12-19";
     src = fetchgit {
       url = "https://codeberg.org/evergarden/nvim";
-      rev = "574fddc3b4c8c42956b4f16d97d41e57db033a65";
-      hash = "sha256-mX8oZab023pIuN6bXOj71jbh9tH1LXMoTK1yIkUT/bQ=";
+      rev = "5f489fa82c8c5504f707236787709be8d99b8b2f";
+      hash = "sha256-MIGhTABvcul1dn4q2EUNGx2iSh/Qp4mXe8xDyIYi7ZI=";
     };
     meta.homepage = "https://codeberg.org/evergarden/nvim";
     meta.license = unfree;
@@ -6893,11 +6893,11 @@ final: prev: {
 
   gitlab-vim = buildVimPlugin {
     pname = "gitlab.vim";
-    version = "1.1.0-unstable-2026-12-16";
+    version = "1.1.0-unstable-2026-12-17";
     src = fetchgit {
       url = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
-      rev = "be9d6393b232a81af60ec4190eaee2fda62cd306";
-      hash = "sha256-Y5Kb4HJIbG7qxnExiFTAuZPxjzszp0oW+8PC7OA9WC8=";
+      rev = "1f3f517238f0c8c45da737f2699be100dc686163";
+      hash = "sha256-Bi+Rgt5gbw3sng2Ai5z1q4osVomLm05NczAIUQhCtVs=";
     };
     meta.homepage = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
     meta.license = unfree;
@@ -7677,12 +7677,12 @@ final: prev: {
 
   hlchunk-nvim = buildVimPlugin {
     pname = "hlchunk.nvim";
-    version = "1.3.0-unstable-2026-08-06";
+    version = "1.3.0-unstable-2026-12-21";
     src = fetchFromGitHub {
       owner = "shellRaining";
       repo = "hlchunk.nvim";
-      rev = "4ddc056e4ca45f1c7dc6aa21935df710b263b1aa";
-      hash = "sha256-1ltHngFFCpbsU+k4osyjl4FKXn0AX7bLz+pCG9My+ac=";
+      rev = "c4af2ff965ea906d25cf8df64bb7882f3529c28f";
+      hash = "sha256-R1jY0bV2RtYUA3C0w5xRVIGroi0hdXTJ/uIgbBpFxXQ=";
     };
     meta.homepage = "https://github.com/shellRaining/hlchunk.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -8139,12 +8139,12 @@ final: prev: {
 
   intellij-lsp-nvim = buildVimPlugin {
     pname = "intellij-lsp.nvim";
-    version = "0-unstable-2026-12-15";
+    version = "0-unstable-2026-12-18";
     src = fetchFromGitHub {
       owner = "jetbrains";
       repo = "intellij-lsp.nvim";
-      rev = "4b10f7a9e2f81476dcd3af05bd5a06334eee0497";
-      hash = "sha256-1cjZEeA7oKRH2ftRk17GWC2zex64e4wXvHFOCBkuzao=";
+      rev = "ceed046c2e058696d20c30744bb6325cb430db3f";
+      hash = "sha256-6/4lm7AgBdyh+6fjzJyEx8UtYoDvZgGofHvqOBnYQhs=";
     };
     meta.homepage = "https://github.com/jetbrains/intellij-lsp.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -8449,12 +8449,12 @@ final: prev: {
 
   jujutsu-nvim = buildVimPlugin {
     pname = "jujutsu.nvim";
-    version = "0-unstable-2026-09-03";
+    version = "0-unstable-2026-12-19";
     src = fetchFromGitHub {
       owner = "yannvanhalewyn";
       repo = "jujutsu.nvim";
-      rev = "fc5a5757b99aace86a0b3f0775347b967990225b";
-      hash = "sha256-c4rz24JCHmKGpELATt1CC3RtI3cdn/Ls+L2QxAIY96k=";
+      rev = "627fe36558941f74125ed592ab16c42822db2b46";
+      hash = "sha256-wZbEiK3PRyOECMEXqttUIRIubMAR+0WAiqt08SYDLYc=";
     };
     meta.homepage = "https://github.com/yannvanhalewyn/jujutsu.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -9553,12 +9553,12 @@ final: prev: {
 
   lspsaga-nvim = buildVimPlugin {
     pname = "lspsaga.nvim";
-    version = "0-unstable-2026-12-11";
+    version = "0-unstable-2026-12-19";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "lspsaga.nvim";
-      rev = "509a0f9ff1f9f976cdab2744393af4a265dca7d5";
-      hash = "sha256-aZH1Ry9jYRV8i7+Ba6yWe42xTTBkzpOFcvkHaExJ5hw=";
+      rev = "c7bd0de9c3eae7dbf4951ae0fecd8d763c98bad1";
+      hash = "sha256-1s03z87KEnJg470aR9zoBsTgjuW6VaOSXrMnqUYC5EQ=";
     };
     meta.homepage = "https://github.com/nvimdev/lspsaga.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -12285,12 +12285,12 @@ final: prev: {
 
   nightfly = buildVimPlugin {
     pname = "nightfly";
-    version = "0-unstable-2026-09-03";
+    version = "0-unstable-2026-12-19";
     src = fetchFromGitHub {
       owner = "bluz71";
       repo = "vim-nightfly-colors";
-      rev = "2c31d07ce05efa92bcb7f893f9c74a846226c898";
-      hash = "sha256-5UcvT5UQ2Rw+NU3UgFHTOiSkxwb9cJYLcF5Pn5tigrA=";
+      rev = "8bcfc076820279514f82b72f7b4afe890904925d";
+      hash = "sha256-WoFiJCgmJ7VAb8yHBLbXmkw3h7JqFhrm/MHGcCfTtgw=";
     };
     meta.homepage = "https://github.com/bluz71/vim-nightfly-colors/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -12649,12 +12649,12 @@ final: prev: {
 
   nvim-autopairs = buildVimPlugin {
     pname = "nvim-autopairs";
-    version = "0.10.0-unstable-2026-10-10";
+    version = "0.10.0-unstable-2026-12-18";
     src = fetchFromGitHub {
       owner = "windwp";
       repo = "nvim-autopairs";
-      rev = "3172f40c16563db871a58f20d205c710ad782311";
-      hash = "sha256-IcVPwyy5rEyuTydWicXVMdhDPyX5dNohN767dmPOzug=";
+      rev = "f44225babc62e66ab77e4a9ab3af5223cbe518e4";
+      hash = "sha256-fkBtMLOFSq2QXkuuc7hj6MV5U2uuJndslHxmhgCHhrI=";
     };
     meta.homepage = "https://github.com/windwp/nvim-autopairs/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -13567,12 +13567,12 @@ final: prev: {
 
   nvim-navbuddy = buildVimPlugin {
     pname = "nvim-navbuddy";
-    version = "0-unstable-2026-12-13";
+    version = "0-unstable-2026-12-20";
     src = fetchFromGitHub {
       owner = "SmiteshP";
       repo = "nvim-navbuddy";
-      rev = "6ad04b7269d6f3f8f6c1aa044af39c23dc3ceaac";
-      hash = "sha256-snEWUeE2A2U36VrQghZKCulGIZ/RR7Fol5xppzlCnW4=";
+      rev = "5b3f95fc74d4cc4bb5af82da6efd7ae17c3efc2f";
+      hash = "sha256-/TlZb5gEqxsxDEazEJtgzf8kKw2hZjfm9VN1s9oRNYc=";
     };
     meta.homepage = "https://github.com/SmiteshP/nvim-navbuddy/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -13987,12 +13987,12 @@ final: prev: {
 
   nvim-surround-wk = buildVimPlugin {
     pname = "nvim-surround-wk";
-    version = "1.1.1-unstable-2026-12-13";
+    version = "1.2.0-unstable-2026-12-19";
     src = fetchFromGitHub {
       owner = "gregorias";
       repo = "nvim-surround-wk";
-      rev = "f5758b5832d834e6dbfa8df3a9934aac7237076c";
-      hash = "sha256-qkETFQewTSE3DjwsKWjQirkJXt1l8utCe6Pr93gQEg8=";
+      rev = "a5ba14b0359c019d8ce947aa589fbd7335864123";
+      hash = "sha256-ZDmRVEOY4i4Oh391+Nnd372EOCxueaNGqmW2B/XERCo=";
     };
     meta.homepage = "https://github.com/gregorias/nvim-surround-wk/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -14085,12 +14085,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-12-12";
+    version = "0.10.0-unstable-2026-12-19";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "194492ac65136f5ad94e1815624cc8c2c59851c1";
-      hash = "sha256-Rw3NbqtgvwuOHHBVzz7SvJDqjNGvSNUhtoWbUxCjf7Q=";
+      rev = "ac130d8d0b6bbcd7e1bb77c350790739557b224b";
+      hash = "sha256-cOdvVuyOYckiH2i5RSUoeqJ0bCTCsO/Wj6ErGy4JBsg=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -15178,12 +15178,12 @@ final: prev: {
 
   pi-nvim = buildVimPlugin {
     pname = "pi.nvim";
-    version = "0-unstable-2026-10-12";
+    version = "0-unstable-2026-12-18";
     src = fetchFromGitHub {
       owner = "pablopunk";
       repo = "pi.nvim";
-      rev = "0ef8a23f4705cb62c299a27b79942ca2c7fba59f";
-      hash = "sha256-sn9MXxkuMmWOFkOPFlY0Ci23L5FUR/1VyIrE+87UaX8=";
+      rev = "8b2d174cd6fa1618629e05d9017ce81403b855e5";
+      hash = "sha256-SLCEi/Zzixnt8KMLRpFAoSmtNpFmUL7qGaYk1M/7de8=";
     };
     meta.homepage = "https://github.com/pablopunk/pi.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -16201,12 +16201,12 @@ final: prev: {
 
   schema-companion-nvim = buildVimPlugin {
     pname = "schema-companion.nvim";
-    version = "0-unstable-2026-05-19";
+    version = "0-unstable-2026-12-18";
     src = fetchFromGitHub {
       owner = "cenk1cenk2";
       repo = "schema-companion.nvim";
-      rev = "b55ca0d99036950b71344d179af0499d8cfa7719";
-      hash = "sha256-PvG+rnKz4tDz4E7CEN4k+sgx+mnKdSlbSLD0lbZb7WE=";
+      rev = "a08284dc0c0715c8e0a6d70979e5f8885614f4ea";
+      hash = "sha256-xe7MmmXbxVPcAYKtTvig73JqyTBS4zCAj30BU0uZeGw=";
     };
     meta.homepage = "https://github.com/cenk1cenk2/schema-companion.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -17745,12 +17745,12 @@ final: prev: {
 
   telescope-hierarchy-nvim = buildVimPlugin {
     pname = "telescope-hierarchy.nvim";
-    version = "0-unstable-2026-10-27";
+    version = "0-unstable-2026-12-17";
     src = fetchFromGitHub {
       owner = "jmacadie";
       repo = "telescope-hierarchy.nvim";
-      rev = "ae78f7a7f2d2aa6fc511efca60a63c491c6ae926";
-      hash = "sha256-OcJwoX8CxbD0fUO+CtGH/DwjRNInwsk3cn+93/XplA0=";
+      rev = "2b3a50d923c877df59b07914d884cf35b2ac4df1";
+      hash = "sha256-YUVdPIqWCSjVy1WsLGphu+xYiahZnVbGVGm+83HU0Zk=";
     };
     meta.homepage = "https://github.com/jmacadie/telescope-hierarchy.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18264,12 +18264,12 @@ final: prev: {
 
   tiny-cmdline-nvim = buildVimPlugin {
     pname = "tiny-cmdline.nvim";
-    version = "0-unstable-2026-12-16";
+    version = "0-unstable-2026-12-17";
     src = fetchFromGitHub {
       owner = "rachartier";
       repo = "tiny-cmdline.nvim";
-      rev = "7f5696b0478c1643db4a401fa78ccefb153645cd";
-      hash = "sha256-YuWyIsng+MTTYJL68D7YcEpgi7BEwQ8ZguyiVV60Jjc=";
+      rev = "8f5baa94dda890e8bcad6e303863a9b677e65707";
+      hash = "sha256-dijk4oxkAazf2F9XCE4Zv9JOAKDafODJZVpCEHtcUE0=";
     };
     meta.homepage = "https://github.com/rachartier/tiny-cmdline.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -21544,11 +21544,11 @@ final: prev: {
 
   vim-graphql = buildVimPlugin {
     pname = "vim-graphql";
-    version = "1.6-unstable-2026-12-12";
+    version = "1.6-unstable-2026-12-19";
     src = fetchFromGitHub {
       owner = "jparise";
       repo = "vim-graphql";
-      rev = "b0b0b71f15f5b043825716793fbc0baa21507a2d";
+      rev = "0528d784bcbd08ca9e415c28ff91f9fefe49955e";
       hash = "sha256-hN+YE6PQnApdK5dKERJBVpKepicYIgsfY5mpZiiOcfE=";
     };
     meta.homepage = "https://github.com/jparise/vim-graphql/";
@@ -22288,12 +22288,12 @@ final: prev: {
 
   vim-just = buildVimPlugin {
     pname = "vim-just";
-    version = "0-unstable-2026-11-19";
+    version = "0-unstable-2026-12-20";
     src = fetchFromGitHub {
       owner = "NoahTheDuke";
       repo = "vim-just";
-      rev = "962c13b3a1ce19fb03054a8196653c4b5ba380db";
-      hash = "sha256-xGDRDBAdiKQnAguDUjUx10sSvSPNULZYPGtgwFPBjR0=";
+      rev = "1692ac82c506e76a691f92c708829e20ef3ce158";
+      hash = "sha256-xOrGexUJ3qUbY7BaOTyc3d39WsAMucCXtGKvvcWnztA=";
     };
     meta.homepage = "https://github.com/NoahTheDuke/vim-just/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -22876,12 +22876,12 @@ final: prev: {
 
   vim-moonfly-colors = buildVimPlugin {
     pname = "vim-moonfly-colors";
-    version = "0-unstable-2026-09-03";
+    version = "0-unstable-2026-12-19";
     src = fetchFromGitHub {
       owner = "bluz71";
       repo = "vim-moonfly-colors";
-      rev = "2c883835f5b7b380a0a9e80695c420f7efebdfe4";
-      hash = "sha256-5Uv9DsUPasnPbBVK6+1WLzZUhV2gcS94CUaQVcds8Uc=";
+      rev = "2b11ac6a8c9c1befac06c0069d0c465991b06340";
+      hash = "sha256-PbgkD73pqsS3PUpfQxI38BDNySVk95ukt3NLQwSOdK0=";
     };
     meta.homepage = "https://github.com/bluz71/vim-moonfly-colors/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26221,12 +26221,12 @@ final: prev: {
 
   y9nika-nvim = buildVimPlugin {
     pname = "y9nika.nvim";
-    version = "0-unstable-2026-12-14";
+    version = "0-unstable-2026-12-18";
     src = fetchFromGitHub {
       owner = "y9san9";
       repo = "y9nika.nvim";
-      rev = "2afd28fdbab112187b4a33814c9772257c3cf04f";
-      hash = "sha256-GWax2mJdQDo3fJj6SYH0rZEzGnXX7Su3UBJkXOFsbJA=";
+      rev = "dfc2b23c91340193ba6d049e1352d77fc59e874d";
+      hash = "sha256-/HnauEk5S7peaHQyB9PUpujrhB5H+ZYGID58J6p1USA=";
     };
     meta.homepage = "https://github.com/y9san9/y9nika.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26433,12 +26433,12 @@ final: prev: {
 
   zen-nvim = buildVimPlugin {
     pname = "zen.nvim";
-    version = "0-unstable-2026-11-15";
+    version = "0-unstable-2026-12-20";
     src = fetchFromGitHub {
       owner = "sand4rt";
       repo = "zen.nvim";
-      rev = "39c4ce6f8317beae6ef8aa0be5ae9a833131b95f";
-      hash = "sha256-ReP4OJrmTDEeG5ZtpzBFsELiPmI3fq98OEavkfNLXp4=";
+      rev = "599a764bc9ab6dea6bf78037cfaf436b03d00bc7";
+      hash = "sha256-eYqcG6te8Kl3yfiQK/WZZcfz8H3Z+fSn686hVO4VFtM=";
     };
     meta.homepage = "https://github.com/sand4rt/zen.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26530,12 +26530,12 @@ final: prev: {
 
   zotcite = buildVimPlugin {
     pname = "zotcite";
-    version = "0.7-unstable-2026-12-15";
+    version = "0.7-unstable-2026-12-18";
     src = fetchFromGitHub {
       owner = "jalvesaq";
       repo = "zotcite";
-      rev = "f150711933d00181160ffd2993157e3742658721";
-      hash = "sha256-GGTdu0Uz9TrUMAkzkjk+ATBxx8+V/bi5I8WcV3OW4nM=";
+      rev = "06e2e8e87fdb8589aafaf836914f34d1048e0b79";
+      hash = "sha256-7NaVs/ZNUs4ALtcenVB7AoTDZAkQAsL4Dhoaym3v8x0=";
     };
     meta.homepage = "https://github.com/jalvesaq/zotcite/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
