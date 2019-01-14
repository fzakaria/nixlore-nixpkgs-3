From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mbed-ls: Update
Date: Mon, 14 Jan 2019 16:02:43 +0000
Message-ID: <53956.patch.a2c59930f355@nixpkgs.nixlore.dev>
In-Reply-To: <53956@nixpkgs.nixlore.dev>
References: <53956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53956/commits/a2c59930f355c1923bf9b0d3b981469fcaa935ab
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mbed-ls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mbed-ls/default.nix b/pkgs/development/python-modules/mbed-ls/default.nix
index cf520f047916..f2eea9816faa 100644
--- a/pkgs/development/python-modules/mbed-ls/default.nix
+++ b/pkgs/development/python-modules/mbed-ls/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "mbed-ls";
-  version = "1.6.2";
+  version = "1.7.8";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0nyb3cw4851cs8201q2fkna0z565j7169vj7wm2c88c8fm6qd21i";
+    sha256 = "0nm4h0d4ijf0vzl10msqg0d3djirsys3j6fl3yda1n9fix3gyrbg";
   };
 
   checkInputs = [
