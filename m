From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] change version to unstable-YYYY-MM-DD as per policy
Date: Sat, 17 Nov 2018 16:43:56 +0000
Message-ID: <50513.patch.d812e296b6a9@nixpkgs.nixlore.dev>
In-Reply-To: <50513@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513/commits/d812e296b6a9d7a4c996fc9f73652da9ad6a69b3
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openconnect_pa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openconnect_pa/default.nix b/pkgs/tools/networking/openconnect_pa/default.nix
index 2070af11e88f..827446fe78df 100644
--- a/pkgs/tools/networking/openconnect_pa/default.nix
+++ b/pkgs/tools/networking/openconnect_pa/default.nix
@@ -3,7 +3,7 @@
 assert (openssl != null) == (gnutls == null);
 
 let
-  version = "7.08";
+  version = "2018-10-08";
   name = "openconnect_pa-${version}";
 in stdenv.mkDerivation {
   inherit name;
