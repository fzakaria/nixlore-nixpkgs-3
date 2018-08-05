From: "Vladyslav Mykhailichenko" <dywedir@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook: 0.1.8 -> 0.2.0
Date: Sun, 05 Aug 2018 09:27:21 +0000
Message-ID: <44494.patch.84568728927b@nixpkgs.nixlore.dev>
In-Reply-To: <44494@nixpkgs.nixlore.dev>
References: <44494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44494/commits/84568728927bc38854712116aee6f8bbffa4e521
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdbook/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/mdbook/default.nix b/pkgs/tools/text/mdbook/default.nix
index 36368e172a29..6074b73b5514 100644
--- a/pkgs/tools/text/mdbook/default.nix
+++ b/pkgs/tools/text/mdbook/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   name = "mdbook-${version}";
-  version = "0.1.8";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "rust-lang-nursery";
     repo = "mdBook";
     rev = "v${version}";
-    sha256 = "1xmw4v19ff6mvimwk5l437wslzw5npy60zdb8r4319bjf32pw9pn";
+    sha256 = "0lmklvpjvi21hcx9cnl6nizgnwflf5hs150yhckik0sp990sdvp7";
   };
 
-  cargoSha256 = "0kcc0b2644qbalz7dnqwxsjdmw1h57k0rjrvwqh8apj2sgl64gyv";
+  cargoSha256 = "0n7jcccp56lv5w8x25zij6big5g3z1wxgh06q7b413nnvj9wq47k";
 
   buildInputs = stdenv.lib.optionals stdenv.isDarwin [ CoreServices ];
 
