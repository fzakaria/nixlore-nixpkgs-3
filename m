From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@sourcediver.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse: 0.99.4 -> 0.99.5
Date: Wed, 22 May 2019 16:35:18 +0000
Message-ID: <61899.patch.cff544bc99c2@nixpkgs.nixlore.dev>
In-Reply-To: <61899@nixpkgs.nixlore.dev>
References: <61899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61899/commits/cff544bc99c2cc64a21bf1f305fa329632593945
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-synapse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 824aacb599db..cde8ae16a332 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -23,11 +23,11 @@ let
 
 in buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "0.99.4";
+  version = "0.99.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "136041apawi05mzc0s4s2chrwgql6l9f1i2iinrgi9dabwlb1qpc";
+    sha256 = "0f50nfddrd4zxyv27wn9k5fxhqqa9kgvk2ijby0pgf61b054dhfn";
   };
 
   patches = [
