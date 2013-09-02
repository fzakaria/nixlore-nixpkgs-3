From: "Danny Wilson" <danny@onlinetouch.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Yes.
Date: Mon, 02 Sep 2013 11:54:33 +0000
Message-ID: <901.patch.3f3a7e9e435b@nixpkgs.nixlore.dev>
In-Reply-To: <901@nixpkgs.nixlore.dev>
References: <901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/901/commits/3f3a7e9e435b735804cb5bf0a6842ce28f440fe5
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/java/jzmq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/java/jzmq/default.nix b/pkgs/development/libraries/java/jzmq/default.nix
index 6208090ad51d..508b188aef72 100644
--- a/pkgs/development/libraries/java/jzmq/default.nix
+++ b/pkgs/development/libraries/java/jzmq/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   '';
 
 
-  maintainers = [ stdenv.lib.maintainers.blue ];
+  maintainers = [ stdenv.lib.maintainers.vizanto ];
   meta = {
     homepage = "http://www.zeromq.org";
     description = "Java bindings for ZeroMQ";
