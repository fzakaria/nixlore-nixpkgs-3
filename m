From: "Michael Zaccari" <michael.zaccari@accelerated.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jruby: 9.0.5.0 -> 9.1.5.0
Date: Mon, 26 Jun 2017 18:53:51 +0000
Message-ID: <26882.patch.107fabf41c35@nixpkgs.nixlore.dev>
In-Reply-To: <26882@nixpkgs.nixlore.dev>
References: <26882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26882/commits/107fabf41c35be91e42c801e5bbc08a70fc1b7e2
X-GitHub-Login: zaccari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/jruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
index e17dd3638731..8fed11829ca8 100644
--- a/pkgs/development/interpreters/jruby/default.nix
+++ b/pkgs/development/interpreters/jruby/default.nix
@@ -3,11 +3,11 @@
 stdenv.mkDerivation rec {
   name = "jruby-${version}";
 
-  version = "9.0.5.0";
+  version = "9.1.5.0";
 
   src = fetchurl {
     url = "https://s3.amazonaws.com/jruby.org/downloads/${version}/jruby-bin-${version}.tar.gz";
-    sha256 = "1wysymqzc7591743f2ycgwpm232y6i050izn72lck44nhnyr5wwy";
+    sha256 = "0rmpbg62cy06pq8xxmnkqc2m2c5kg1kj816wbrf7qjdlzfpg7r18";
   };
 
   buildInputs = [ makeWrapper ];
