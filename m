From: "Jeffrey David Johnson" <jefdaj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] update bitcoin-xt and add bitcoin-classic
Date: Sat, 30 Jan 2016 23:03:49 +0000
Message-ID: <12706.patch.50b29f6877f2@nixpkgs.nixlore.dev>
In-Reply-To: <12706@nixpkgs.nixlore.dev>
References: <12706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12706/commits/50b29f6877f209b61ffa28e6e7bebe02b4f9aea0
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/bitcoin-xt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/altcoins/bitcoin-xt.nix b/pkgs/applications/altcoins/bitcoin-xt.nix
index 9ea0ba1e36fd..9b86bf2b3d5a 100644
--- a/pkgs/applications/altcoins/bitcoin-xt.nix
+++ b/pkgs/applications/altcoins/bitcoin-xt.nix
@@ -40,4 +40,4 @@ stdenv.mkDerivation rec{
     license = licenses.mit;
     platforms = platforms.unix;
   };
-
+}
