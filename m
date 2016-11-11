From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pangoxsl: Use sha256
Date: Fri, 11 Nov 2016 02:38:07 +0000
Message-ID: <20328.patch.b43a43d7a1fc@nixpkgs.nixlore.dev>
In-Reply-To: <20328@nixpkgs.nixlore.dev>
References: <20328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20328/commits/b43a43d7a1fcb046e4ac39f521712e6afd84c745
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pangoxsl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pangoxsl/default.nix b/pkgs/development/libraries/pangoxsl/default.nix
index 4a98704559b7..38f1496062e6 100644
--- a/pkgs/development/libraries/pangoxsl/default.nix
+++ b/pkgs/development/libraries/pangoxsl/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation {
   name = "pangoxsl-1.6.0.3";
   src = fetchurl {
     url = mirror://sourceforge/pangopdf/pangoxsl-1.6.0.3.tar.gz;
-    md5 = "c98bad47ffa7de2e946a8e35d45e071c";
+    sha256 = "1wcd553nf4nwkrfrh765cyzwj9bsg7zpkndg2hjs8mhwgx04lm8n";
   };
 
   buildInputs = [
