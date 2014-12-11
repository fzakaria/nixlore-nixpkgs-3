From: "Shaun Sharples" <shaun.sharples@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskell-ekg-bosun: update to 1.0.3
Date: Thu, 11 Dec 2014 11:20:16 +0000
Message-ID: <5293.patch.85e6a89a17cb@nixpkgs.nixlore.dev>
In-Reply-To: <5293@nixpkgs.nixlore.dev>
References: <5293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5293/commits/85e6a89a17cbccd760b52ce933cae3ff3f831718
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/ekg-bosun/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/ekg-bosun/default.nix b/pkgs/development/libraries/haskell/ekg-bosun/default.nix
index 23876662f2ae..e4074ddd1ff7 100644
--- a/pkgs/development/libraries/haskell/ekg-bosun/default.nix
+++ b/pkgs/development/libraries/haskell/ekg-bosun/default.nix
@@ -6,8 +6,8 @@
 
 cabal.mkDerivation (self: {
   pname = "ekg-bosun";
-  version = "1.0.2";
-  sha256 = "0q32yvl5j59s22v357j8vx0i3b5cd0gygh7gyibym5ka5d5xd82m";
+  version = "1.0.3";
+  sha256 = "0mlfsmw1aa24p6fhml8m2dj2v7hrp91a9d3cfl74rr8z8am61mqc";
   buildDepends = [
     aeson ekgCore httpClient lens network networkUri text time
     unorderedContainers vector wreq
