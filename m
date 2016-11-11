From: "Kovacsics Robert (NixOS)" <kovirobi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-plover: 3.0.0 -> 3.1.0
Date: Fri, 11 Nov 2016 08:35:49 +0000
Message-ID: <20337.patch.4402a3c599c6@nixpkgs.nixlore.dev>
In-Reply-To: <20337@nixpkgs.nixlore.dev>
References: <20337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20337/commits/4402a3c599c6da6abd7619614fe58d658d246998
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a51ea9dca528..b7e904a83124 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14839,7 +14839,7 @@ in {
 
   plover = buildPythonPackage rec {
     name = "plover-${version}";
-    version = "3.0.0";
+    version = "3.1.0";
     disabled = !isPy27;
 
     meta = {
@@ -14850,7 +14850,7 @@ in {
 
     src = pkgs.fetchurl {
       url = "https://github.com/openstenoproject/plover/archive/v${version}.tar.gz";
-      sha256 = "1jja37nhiypdx1z6cazp8ffsf0z3yqmpdbprpdzf668lcb422rl0";
+      sha256 = "1zdlgyjp93sfvk6by7rsh9hj4ijzplglrxpcpkcir6c3nq2bixl4";
     };
 
     # This is a fix for https://github.com/pypa/pip/issues/3624 causing regression https://github.com/pypa/pip/issues/3781
