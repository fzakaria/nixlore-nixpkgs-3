From: "Bryan Gardiner" <bog@khumba.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netbeans: 7.4 -> 8.0.2
Date: Wed, 30 Sep 2015 05:15:49 +0000
Message-ID: <10150.patch.30cd66910ed3@nixpkgs.nixlore.dev>
In-Reply-To: <10150@nixpkgs.nixlore.dev>
References: <10150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10150/commits/30cd66910ed3546ee7d8ab7007598e408e998e7c
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/netbeans/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/netbeans/default.nix b/pkgs/applications/editors/netbeans/default.nix
index 79dbb589d236..1f8d3f700eae 100644
--- a/pkgs/applications/editors/netbeans/default.nix
+++ b/pkgs/applications/editors/netbeans/default.nix
@@ -11,10 +11,10 @@ let
   };
 in
 stdenv.mkDerivation {
-  name = "netbeans-7.4";
+  name = "netbeans-8.0.2";
   src = fetchurl {
-    url = http://download.netbeans.org/netbeans/7.4/final/zip/netbeans-7.4-201310111528.zip;
-    sha256 = "0nrnghnsdix5cmp86xi1gmvarhjk2k8mlbld3dfa9impm8gpv6mx";
+    url = http://download.netbeans.org/netbeans/8.0.2/final/zip/netbeans-8.0.2-201411181905.zip;
+    sha256 = "1h9cqpwsnrhcnn4fqz3rr4s5jln8cfwki8af9zikq9j6aza337xv";
   };
   buildCommand = ''
     # Unpack and copy the stuff
