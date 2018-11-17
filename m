From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] add missing unstable
Date: Sat, 17 Nov 2018 16:43:57 +0000
Message-ID: <50513.patch.d79d7fbde9ef@nixpkgs.nixlore.dev>
In-Reply-To: <50513@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513/commits/d79d7fbde9efcb8f74223acf56ebe586a69e4a4a
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openconnect_pa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openconnect_pa/default.nix b/pkgs/tools/networking/openconnect_pa/default.nix
index 827446fe78df..83e7cac14f10 100644
--- a/pkgs/tools/networking/openconnect_pa/default.nix
+++ b/pkgs/tools/networking/openconnect_pa/default.nix
@@ -3,7 +3,7 @@
 assert (openssl != null) == (gnutls == null);
 
 let
-  version = "2018-10-08";
+  version = "unstable-2018-10-08";
   name = "openconnect_pa-${version}";
 in stdenv.mkDerivation {
   inherit name;
