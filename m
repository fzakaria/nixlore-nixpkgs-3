From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exa: 0.8.0 -> 2019-01-26
Date: Sun, 27 Jan 2019 15:06:01 +0000
Message-ID: <54702.patch.3c9192e90b1b@nixpkgs.nixlore.dev>
In-Reply-To: <54702@nixpkgs.nixlore.dev>
References: <54702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54702/commits/3c9192e90b1becf0022d78b4c9b601bc9c7095c9
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/exa/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/exa/default.nix b/pkgs/tools/misc/exa/default.nix
index 2e6753cec347..f036c51319f6 100644
--- a/pkgs/tools/misc/exa/default.nix
+++ b/pkgs/tools/misc/exa/default.nix
@@ -6,15 +6,15 @@ with rustPlatform;
 
 buildRustPackage rec {
   name = "exa-${version}";
-  version = "0.8.0";
+  version = "2019-01-26";
 
-  cargoSha256 = "08zzn3a32xfjkmpawcjppn1mr26ws3iv40cckiz8ldz4qc8y9gdh";
+  cargoSha256 = "1kv4g31cl6x68nigxg38iixm4gjfj9x27zyjlfpaf5jx6lkwda44";
 
   src = fetchFromGitHub {
     owner = "ogham";
     repo = "exa";
-    rev = "v${version}";
-    sha256 = "0jy11a3xfnfnmyw1kjmv4ffavhijs8c940kw24vafklnacx5n88m";
+    rev = "058b4a57bdb1e25cbdacc0fbd1eefc09bc5f1e95";
+    sha256 = "17rj4cavmj3r75296p4m907wccd9gwl95488i62lddy5j1xxm927";
   };
 
   nativeBuildInputs = [ cmake pkgconfig perl ];
