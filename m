From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] vimPlugins: update on 2026-12-24
Date: Thu, 24 Dec 2026 10:41:58 +0000
Message-ID: <606850.patch.79384cebb5b1@nixpkgs.nixlore.dev>
In-Reply-To: <606850@nixpkgs.nixlore.dev>
References: <606850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606850/commits/79384cebb5b1b8bd73fafc4721ea4fc98613c661
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 132 +++++++++---------
 .../editors/vim/plugins/overrides.nix         |   2 +
 2 files changed, 68 insertions(+), 66 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e6f0f6f2f1b4..5c2d09aa47d6 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-12-18";
+    version = "0-unstable-2026-12-23";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "1d0f91de33e3c508cd872129332704a4201d262c";
-      hash = "sha256-hzy/23FE5vBEibJuqgEPRfxGsDXIyE+/1MM78/0zofA=";
+      rev = "dc1d4442c946edaec7ddc2b17993360d4dd18f9f";
+      hash = "sha256-xkcGIdlb9jLilE0fo5OJeuvlEl4itOaGN2nmd6ZqObY=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -883,12 +883,12 @@ final: prev: {
 
   ale = buildVimPlugin {
     pname = "ale";
-    version = "4.0.0-unstable-2026-12-20";
+    version = "4.0.0-unstable-2026-12-23";
     src = fetchFromGitHub {
       owner = "dense-analysis";
       repo = "ale";
-      rev = "19c7c28dc8bad3e6077f78443081e708b1bb7910";
-      hash = "sha256-k7ArzwXysQs8TC52IID1k5IPErqs17Q4XNzV00j4X7o=";
+      rev = "668b93087e03b6dcaacde41dc7dde48f3f66d4a7";
+      hash = "sha256-fLJtvZIWnOeywTLYqM/gkWlIFNgBONUDgbiAZD+dfmU=";
     };
     meta.homepage = "https://github.com/dense-analysis/ale/";
     meta.license = getLicenseFromSpdxId "BSD-2-Clause";
@@ -2716,12 +2716,12 @@ final: prev: {
 
   cmake-tools-nvim = buildVimPlugin {
     pname = "cmake-tools.nvim";
-    version = "0-unstable-2026-12-10";
+    version = "0-unstable-2026-12-22";
     src = fetchFromGitHub {
       owner = "Civitasv";
       repo = "cmake-tools.nvim";
-      rev = "9b6b06f80d22c16080cc2efd06c63e9fe852e609";
-      hash = "sha256-w6sV/hc6y22dJt204xQjsPb1NoHP1U/QBV1kD3/L8vk=";
+      rev = "12fd1e16df3c62841367d2b7bf9601ab7e59d79d";
+      hash = "sha256-Wk7xOXHuVUtGwJnYrcwPREoKkil+XMzsB+FCJnf7xCI=";
     };
     meta.homepage = "https://github.com/Civitasv/cmake-tools.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -3555,12 +3555,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-12-17";
+    version = "0.0.82-unstable-2026-12-23";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "6330c53bd77a855eecac720bee39093b71dafbe3";
-      hash = "sha256-4PTgJGFHhaZzTr7reaoK7Lj0rkrcPy9HRrw1Fq9NVdk=";
+      rev = "2314ea9892c93a190c35b9aad0a0e069aac19076";
+      hash = "sha256-Cir8RxAwULO1J2aBHMZ79FwffiN7YESx0EY4EmvwYiU=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5560,12 +5560,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "0-unstable-2026-12-20";
+    version = "0-unstable-2026-12-21";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "a62b29754817e0135a2765e9baf0ce5e55ab0b7e";
-      hash = "sha256-ZWC7G2jPJD0nKZMRMC0VH8fGWCojN2BJ3MNTlZWuW/o=";
+      rev = "0551c04b4c587c8fef76a9198980f4824307b3c0";
+      hash = "sha256-58rvF0QaEMmVT5kqPdyXBLd1Czji4FmJkc0xDqw+w5g=";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -7677,12 +7677,12 @@ final: prev: {
 
   hlchunk-nvim = buildVimPlugin {
     pname = "hlchunk.nvim";
-    version = "1.3.0-unstable-2026-12-21";
+    version = "1.3.0-unstable-2026-12-24";
     src = fetchFromGitHub {
       owner = "shellRaining";
       repo = "hlchunk.nvim";
-      rev = "c4af2ff965ea906d25cf8df64bb7882f3529c28f";
-      hash = "sha256-R1jY0bV2RtYUA3C0w5xRVIGroi0hdXTJ/uIgbBpFxXQ=";
+      rev = "bca38dd7ff5e3ad06a8de7a3e72e0570fb23bca3";
+      hash = "sha256-kNAdN7ry+8qW/9SpfrkrMLOUwRPsHjiQzAY37ll82DA=";
     };
     meta.homepage = "https://github.com/shellRaining/hlchunk.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -8139,12 +8139,12 @@ final: prev: {
 
   intellij-lsp-nvim = buildVimPlugin {
     pname = "intellij-lsp.nvim";
-    version = "0-unstable-2026-12-18";
+    version = "0-unstable-2026-12-23";
     src = fetchFromGitHub {
       owner = "jetbrains";
       repo = "intellij-lsp.nvim";
-      rev = "ceed046c2e058696d20c30744bb6325cb430db3f";
-      hash = "sha256-6/4lm7AgBdyh+6fjzJyEx8UtYoDvZgGofHvqOBnYQhs=";
+      rev = "2d83e4f44aab892c7e60a1b81e93182e8bb26226";
+      hash = "sha256-P6Qogx/kuCty4+OCSPNtsww6WAm07JPylhfD3FFyiQY=";
     };
     meta.homepage = "https://github.com/jetbrains/intellij-lsp.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -9749,12 +9749,12 @@ final: prev: {
 
   markdown-nvim = buildVimPlugin {
     pname = "markdown.nvim";
-    version = "0-unstable-2026-11-19";
+    version = "0-unstable-2026-12-22";
     src = fetchFromGitHub {
       owner = "tadmccorkle";
       repo = "markdown.nvim";
-      rev = "b2fd7066a1be273ac98ec8cbeef2898912118d06";
-      hash = "sha256-CWz8cs08AMYpXXck9TGrJ7PWp5/R3fUPy6U/is3nBLw=";
+      rev = "6e9c8daee2741101648b9bc908883c1d9728ca6b";
+      hash = "sha256-BzfqbgfgLGikgE8W7gva1+CwKi7ViJClHtpdmDJMr+w=";
     };
     meta.homepage = "https://github.com/tadmccorkle/markdown.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11318,12 +11318,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-12-15";
+    version = "1.4.0-unstable-2026-12-24";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "662140696eae75116683da40103a387178b3a7dc";
-      hash = "sha256-L3ycHBfJaV6uwK6tTDUKD06LyB9aYayopaNZEu4/W+s=";
+      rev = "c08955f16a86e51deeb43093ef1994e598e6cd52";
+      hash = "sha256-udqS5XQ2On8kqz4q2FPlEJGUq0Cy0U2HB0MbdsDXq+g=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -11402,12 +11402,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "3.0.0-unstable-2026-12-14";
+    version = "3.0.0-unstable-2026-12-23";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "d2e984a303db33cf8575201b6a96e29bf757bbcf";
-      hash = "sha256-z9dmwmuVDpskHAZ/sPlC/IxiWEbhWOYsUJZMzEfVbiE=";
+      rev = "c8839987084ddcd971f6bee10aeb6de76888c338";
+      hash = "sha256-9FQe972KvNCR/3K52AEHdgVSZVfiaFg0KRWWoG5Qb58=";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -12579,12 +12579,12 @@ final: prev: {
 
   nvchad = buildVimPlugin {
     pname = "nvchad";
-    version = "2.5-unstable-2026-10-24";
+    version = "2.5-unstable-2026-12-24";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "nvchad";
-      rev = "87d6a41ec07ab995de912a892749b6b4805ad2b3";
-      hash = "sha256-QR4qmJLisyIr4I40vTXWfQQZhKrzwNxb0A+u2/GHDbk=";
+      rev = "0805d9bd5aec61ce568dc39025464180bb71affe";
+      hash = "sha256-Ja+6mzIFyjG31F9WHNaQ6dBWWm32AolcGQl4PcjVfUY=";
     };
     meta.homepage = "https://github.com/nvchad/nvchad/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -12593,12 +12593,12 @@ final: prev: {
 
   nvchad-ui = buildVimPlugin {
     pname = "nvchad-ui";
-    version = "0-unstable-2026-11-11";
+    version = "0-unstable-2026-12-24";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "ui";
-      rev = "efb7edef6789548fd02ac88b8d47b3e344031c53";
-      hash = "sha256-n8Hi6KaeKIeq8lkGJwgT7fljkCnOmNYiAs2ZSD8sDZc=";
+      rev = "0ac1eee382861a86fbdfc82c78f6ea70388d6fff";
+      hash = "sha256-o7jULb21eDLOdY8U7nHMe9LNrLULUIqFTM33Xlt7hbU=";
     };
     meta.homepage = "https://github.com/nvchad/ui/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -14085,12 +14085,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-12-19";
+    version = "0.10.0-unstable-2026-12-23";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "ac130d8d0b6bbcd7e1bb77c350790739557b224b";
-      hash = "sha256-cOdvVuyOYckiH2i5RSUoeqJ0bCTCsO/Wj6ErGy4JBsg=";
+      rev = "0ea9b65612c28ea189430686c57c37df9b0b9551";
+      hash = "sha256-6VYPisRbcpHC6VNGb9Ur0X4rrLOBKHbMlxJ9FO/s5K8=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14099,12 +14099,12 @@ final: prev: {
 
   nvim-treesitter-context = buildVimPlugin {
     pname = "nvim-treesitter-context";
-    version = "1.0.0-unstable-2026-12-16";
+    version = "1.0.0-unstable-2026-12-22";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter-context";
-      rev = "020b45f4e7ae427bbd1f2379079c13b34319fd3b";
-      hash = "sha256-7+P9KK6NX8E1q7Mmn89no1nL2yW7a7BiR9bV+g/P2bk=";
+      rev = "31ec3ecf0e9b3b62d6e725e4aeba5c4d19699800";
+      hash = "sha256-lAAty1jRNBm85cVmwpGhlHi6OUh2DBmHQsYz+2zIcjU=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter-context/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14141,12 +14141,12 @@ final: prev: {
 
   nvim-treesitter-textobjects = buildVimPlugin {
     pname = "nvim-treesitter-textobjects";
-    version = "0-unstable-2026-09-03";
+    version = "0-unstable-2026-12-22";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter-textobjects";
-      rev = "5c7b0263797dfd1bd6202f2b219f3b53a80b2187";
-      hash = "sha256-5f2oiz/c/7/cIj+AUaFuB+sm7ZAfwoQeY4r3+XfUDrI=";
+      rev = "34c0fd669f59b4e4f3d5d0e35989007cce9d7a4c";
+      hash = "sha256-r/v391J0AJM+YC18pepI7bM2OBq3PaKSaMb8onXaR8o=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14169,12 +14169,12 @@ final: prev: {
 
   nvim-ts-autotag = buildVimPlugin {
     pname = "nvim-ts-autotag";
-    version = "0-unstable-2026-12-13";
+    version = "0-unstable-2026-12-24";
     src = fetchFromGitHub {
       owner = "windwp";
       repo = "nvim-ts-autotag";
-      rev = "dbecc3dacf47cfb6a68c444fc2243034986a61ee";
-      hash = "sha256-3u0NXsegCDprjSXQa8TKe68IEZ199prz6BMVp959rGY=";
+      rev = "1d0a655cbb22cfd01d489bf95e990b40d075b477";
+      hash = "sha256-WsvurrzI9z3/IgkcWLioJOiXvK15rjAc5PAlz//+VEg=";
     };
     meta.homepage = "https://github.com/windwp/nvim-ts-autotag/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14813,12 +14813,12 @@ final: prev: {
 
   outline-nvim = buildVimPlugin {
     pname = "outline.nvim";
-    version = "1.2.0-unstable-2026-11-19";
+    version = "1.2.0-unstable-2026-12-21";
     src = fetchFromGitHub {
       owner = "hedyhli";
       repo = "outline.nvim";
-      rev = "6f95d46ff1d128fd4e6ec77f660caec6ad40a122";
-      hash = "sha256-o4dMbOiqdfcFcNdsWkAkHJTj5/dHh4wRX7FKALmJvQE=";
+      rev = "3d99c3b371f2f833d9a46a312b78408e1edeb0c1";
+      hash = "sha256-U0/uxh9dx6bsSRoMd3VcOM73WKjCWgiCqbwu++Ggnc0=";
     };
     meta.homepage = "https://github.com/hedyhli/outline.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -15823,12 +15823,12 @@ final: prev: {
 
   refactoring-nvim = buildVimPlugin {
     pname = "refactoring.nvim";
-    version = "0-unstable-2026-11-28";
+    version = "0-unstable-2026-12-21";
     src = fetchFromGitHub {
       owner = "theprimeagen";
       repo = "refactoring.nvim";
-      rev = "179db16c5e8a7fff09065cf5780ba68798125fea";
-      hash = "sha256-+hf7+YADnIJa66mUvV8wszqcEvEGoLZKJlCbNzLpJY0=";
+      rev = "6eb1eaf0401a3c51a906a78f546aac4a41378b4c";
+      hash = "sha256-XvB/Kkxt7/kJEuZ6W93pwUHGnLpHuflQec3SX3AZDzI=";
     };
     meta.homepage = "https://github.com/theprimeagen/refactoring.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -16425,12 +16425,12 @@ final: prev: {
 
   sidekick-nvim = buildVimPlugin {
     pname = "sidekick.nvim";
-    version = "2.3.0-unstable-2026-12-13";
+    version = "2.3.0-unstable-2026-12-21";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "sidekick.nvim";
-      rev = "e22f2d19e06440123ef03060952eae1b9a3e66d5";
-      hash = "sha256-D18hTpmidAqqXIHzenazajIUQbmlcX/FxwKW/gi+/r8=";
+      rev = "1766d2d4e34613cfa32c805f4e3a0566e99de387";
+      hash = "sha256-b0kHipeuuwiX7HwVG+FaRQJn1iLcTLvyOhGQ5oIRMGI=";
     };
     meta.homepage = "https://github.com/folke/sidekick.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -17956,12 +17956,12 @@ final: prev: {
 
   telescope_hoogle = buildVimPlugin {
     pname = "telescope_hoogle";
-    version = "0-unstable-2026-09-01";
+    version = "0-unstable-2026-12-21";
     src = fetchFromGitHub {
       owner = "luc-tielen";
       repo = "telescope_hoogle";
-      rev = "5cef29de23066d75549c73c9936eb8afef6be1c7";
-      hash = "sha256-AkYLMawe9dfNyBkVAKPZ9tYj96aeBGiX2CvpP5MQv4o=";
+      rev = "b34a3a366c478859054abe8820d2227c94034231";
+      hash = "sha256-k6JkMPlSmaG0Q8y09M49wM+IpqKn7KHalGJ71aMHJSA=";
     };
     meta.homepage = "https://github.com/luc-tielen/telescope_hoogle/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -19192,12 +19192,12 @@ final: prev: {
 
   vifm-vim = buildVimPlugin {
     pname = "vifm.vim";
-    version = "0.14-unstable-2026-12-12";
+    version = "0.14-unstable-2026-12-21";
     src = fetchFromGitHub {
       owner = "vifm";
       repo = "vifm.vim";
-      rev = "c5be648e25aea46a3f8869840e6d2a83bcff3954";
-      hash = "sha256-AnBzNvaDVt9C5s4FHssSt9j8hCnr5xzCx1+hIqRjQH0=";
+      rev = "8e47c05bf76c699a3fc22ae26963478ce9db94c1";
+      hash = "sha256-Vo+AflsBhnN2jd338uf0f3RC+XFfIpfCNhS+9QkxHeg=";
     };
     meta.homepage = "https://github.com/vifm/vifm.vim/";
     meta.license = unfree;
@@ -26221,12 +26221,12 @@ final: prev: {
 
   y9nika-nvim = buildVimPlugin {
     pname = "y9nika.nvim";
-    version = "0-unstable-2026-12-18";
+    version = "0-unstable-2026-12-24";
     src = fetchFromGitHub {
       owner = "y9san9";
       repo = "y9nika.nvim";
-      rev = "dfc2b23c91340193ba6d049e1352d77fc59e874d";
-      hash = "sha256-/HnauEk5S7peaHQyB9PUpujrhB5H+ZYGID58J6p1USA=";
+      rev = "2aa0004fc7dad15c2e7535ffd5abbc616e5c79b6";
+      hash = "sha256-So1t81ziUGprMM1tmdgQ9AB3L2Md/vQtFaW/NLCX0J8=";
     };
     meta.homepage = "https://github.com/y9san9/y9nika.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 74a6627abb8a..d1e3aaac203b 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3266,6 +3266,7 @@ assertNoAdditions {
       "nvchad.configs.mason"
       "nvchad.configs.nvimtree"
       "nvchad.configs.telescope"
+      "nvchad.configs.blink"
     ];
   };
 
@@ -3280,6 +3281,7 @@ assertNoAdditions {
       "nvchad.cheatsheet.simple"
       "nvchad.blink.config"
       "nvchad.au"
+      "nvchad.cmp.config"
       # Circular dependency with base46
       "nvchad.utils"
       "nvchad.themes.api"
