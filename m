From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] vimPlugins.nvim-treesitter: update grammars
Date: Mon, 14 Dec 2026 17:16:05 +0000
Message-ID: <602402.patch.9f975158005d@nixpkgs.nixlore.dev>
In-Reply-To: <602402@nixpkgs.nixlore.dev>
References: <602402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602402/commits/9f975158005df113e3bc6bd874a1b85275e5b6e9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 66 +++++++++----------
 1 file changed, 33 insertions(+), 33 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index e36dbd2af9c3..2061e1bef5ea 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -731,12 +731,12 @@
     };
     erlang = buildGrammar {
       language = "erlang";
-      version = "0.0.0+rev=d40106a";
+      version = "0.0.0+rev=050f27b";
       src = fetchFromGitHub {
         owner = "WhatsApp";
         repo = "tree-sitter-erlang";
-        rev = "d40106aa0d6077beea08c5e14b901d98ab79d224";
-        hash = "sha256-4Bm3+A8XXBmwHdBukkVuy2lJ8SrS1dVRENZjBwOCLJ8=";
+        rev = "050f27b277519c217b370b25e1977f1fa5da3027";
+        hash = "sha256-FWug6xsj3qKy4LuyJdGQPCWFJ8DR2jyZc5cO4xKxJK4=";
       };
       meta.homepage = "https://github.com/WhatsApp/tree-sitter-erlang";
     };
@@ -1060,12 +1060,12 @@
     };
     go = buildGrammar {
       language = "go";
-      version = "0.0.0+rev=8a58344";
+      version = "0.0.0+rev=228db22";
       src = fetchFromGitHub {
         owner = "stefanvanburen";
         repo = "tree-sitter-go";
-        rev = "8a58344a705a0a2bc6cbfe8a47889505c7e989d5";
-        hash = "sha256-VSyJDDKZLtlcBVfrGvNyTxLVYpfVHWLZM6EMn3Uj8Mg=";
+        rev = "228db229cbf039a2adddb7c74fae11a45c11cbc4";
+        hash = "sha256-NO2vA2S4AwXa167ji4rHmEv5dCtvPW+lYO08mU0sHJg=";
       };
       meta.homepage = "https://github.com/stefanvanburen/tree-sitter-go";
     };
@@ -1920,12 +1920,12 @@
     };
     mlir = buildGrammar {
       language = "mlir";
-      version = "0.0.0+rev=a07be11";
+      version = "0.0.0+rev=e20d416";
       src = fetchFromGitHub {
         owner = "artagnon";
         repo = "tree-sitter-mlir";
-        rev = "a07be11d7689880d6ad867c0dbe1d68e34ddc626";
-        hash = "sha256-9l7Sgl1rCgb4owWkJe9gdJyou/0PEX7xS0u8txhLZ3Y=";
+        rev = "e20d4161cf6bc4d5785226460b386c396b506161";
+        hash = "sha256-kFdntQzTzIN20dsncg7xt6UcFocSS9b8hb0NJO/q/6s=";
       };
       generate = true;
       meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -1954,12 +1954,12 @@
     };
     nickel = buildGrammar {
       language = "nickel";
-      version = "0.0.0+rev=fd65591";
+      version = "0.0.0+rev=993603d";
       src = fetchFromGitHub {
         owner = "nickel-lang";
         repo = "tree-sitter-nickel";
-        rev = "fd65591d3c7812b0e3e733506f3f08a354a38ea6";
-        hash = "sha256-882e4ot/nEaRZ+YvVxn8IIfVlhmD44AnWgEhp5xfN6U=";
+        rev = "993603d47173b0b6098f92a4d6a89505f719fec2";
+        hash = "sha256-dZRoGorgqohPI3QMd6q6zK3Yn8Q2MruxLUJlRSoV4SA=";
       };
       meta.homepage = "https://github.com/nickel-lang/tree-sitter-nickel";
     };
@@ -2142,12 +2142,12 @@
     };
     perl = buildGrammar {
       language = "perl";
-      version = "0.0.0+rev=b509385";
+      version = "0.0.0+rev=958801e";
       src = fetchFromGitHub {
         owner = "tree-sitter-perl";
         repo = "tree-sitter-perl";
-        rev = "b5093852a9403eefd1ff87ea932bae141737d57c";
-        hash = "sha256-Ll923NtSul0fG0z80RmceL52fHVI9fG3YeOp9BPw9XI=";
+        rev = "958801eabfa4c0e4e5d7fc618d76836b65ef43a9";
+        hash = "sha256-9wVG5nVeQXxT1IBbtFLNpU/Bw8pwHQQ66pqIFKik1OU=";
       };
       generate = true;
       meta.homepage = "https://github.com/tree-sitter-perl/tree-sitter-perl";
@@ -2692,12 +2692,12 @@
     };
     scala = buildGrammar {
       language = "scala";
-      version = "0.0.0+rev=5bcbc36";
+      version = "0.0.0+rev=f5d6aad";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-scala";
-        rev = "5bcbc364dd22214a2b7266da7fb9f8150846845a";
-        hash = "sha256-mO9bXBa9bbwe10xSRxPt95RD5CLYuBY/cifiJPjqEw4=";
+        rev = "f5d6aad9c5f1b77c547b39b094c279ec31611437";
+        hash = "sha256-hPvRYQ+r+deGcABGC/3FyYCd/j0Rl36SNuEItkfB5iQ=";
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-scala";
     };
@@ -2784,12 +2784,12 @@
     };
     smali = buildGrammar {
       language = "smali";
-      version = "0.0.0+rev=fdfa6a1";
+      version = "0.0.0+rev=cdf4fd7";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-smali";
-        rev = "fdfa6a1febc43c7467aa7e937b87b607956f2346";
-        hash = "sha256-S0U6Xuntz16DrpYwSqMQu8Cu7UuD/JufHUxIHv826yw=";
+        rev = "cdf4fd71a6e24cc1da5b1061420f2489fc9e8ff3";
+        hash = "sha256-/xHyhOxAmsRaUe1VSOsmPmEgthE3JJQe9lev+XM88S8=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-smali";
     };
@@ -3018,12 +3018,12 @@
     };
     swift = buildGrammar {
       language = "swift";
-      version = "0.0.0+rev=1522fed";
+      version = "0.0.0+rev=722a65a";
       src = fetchFromGitHub {
         owner = "alex-pinkus";
         repo = "tree-sitter-swift";
-        rev = "1522fed823178386830423694566de6ec27afe22";
-        hash = "sha256-nv4CEDLRiUq68sHboOHr7lAaNJlVaZKCYVNGe/FClyw=";
+        rev = "722a65a4e1d504534a7dde2053cf6d98e746d9b3";
+        hash = "sha256-khBIJU9cSJT7A0B2THT14stzL7Rhdt3uFHD5BlBFwH4=";
       };
       generate = true;
       meta.homepage = "https://github.com/alex-pinkus/tree-sitter-swift";
@@ -3063,12 +3063,12 @@
     };
     t32 = buildGrammar {
       language = "t32";
-      version = "0.0.0+rev=45b3830";
+      version = "0.0.0+rev=d36444f";
       src = fetchFromGitHub {
         owner = "xasc";
         repo = "tree-sitter-t32";
-        rev = "45b3830dfd4684e4764c1486bb966ab37ab869fe";
-        hash = "sha256-E8IQ5WaIRQFApzBmR2CabvAV/hXheeTVCJw34ekwxUc=";
+        rev = "d36444f35ca71cc2dbd4c7db6ef872281fafedd1";
+        hash = "sha256-t54fDbuzHfuL3pPgJrnuFb1Eg0r2TvoF0uQMRwCiExE=";
       };
       meta.homepage = "https://github.com/xasc/tree-sitter-t32";
     };
@@ -3283,12 +3283,12 @@
     };
     typespec = buildGrammar {
       language = "typespec";
-      version = "0.0.0+rev=395bef1";
+      version = "0.0.0+rev=6775617";
       src = fetchFromGitHub {
         owner = "happenslol";
         repo = "tree-sitter-typespec";
-        rev = "395bef1e1eb4dd18365401642beb534e8a244056";
-        hash = "sha256-N+clb40CgGzjyvC9b/qMhbSUZ6VsLJzK7N1k5iq2seY=";
+        rev = "6775617c3b7b2fe1bdcd39a14ba7de6c94bb4348";
+        hash = "sha256-cB8zY86W3gal7pnobjieqs4InKAh9uWTHydoq+BFmRc=";
       };
       meta.homepage = "https://github.com/happenslol/tree-sitter-typespec";
     };
@@ -3406,12 +3406,12 @@
     };
     vhdl = buildGrammar {
       language = "vhdl";
-      version = "0.0.0+rev=9227191";
+      version = "0.0.0+rev=2c1f70a";
       src = fetchFromGitHub {
         owner = "jpt13653903";
         repo = "tree-sitter-vhdl";
-        rev = "9227191efb27264fd10544936126a26cb21522da";
-        hash = "sha256-MJUUqmLKzJxqeS2zIEUWli+ZJfmrkqEeTgIKSSQMiMk=";
+        rev = "2c1f70a3d2fdfb5828fb87d11df58822a1d642bd";
+        hash = "sha256-4MUbE3sKOndeBRT0G1t9QlaZvLw5I9/7220NZ/cKLuc=";
       };
       meta.homepage = "https://github.com/jpt13653903/tree-sitter-vhdl";
     };
