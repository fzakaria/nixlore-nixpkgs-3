From: "Benjamin Hipple" <benjamin.hipple@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpp-ethereum: fix description metadata
Date: Sat, 17 Dec 2016 03:50:55 +0000
Message-ID: <21223.patch.54f460a58503@nixpkgs.nixlore.dev>
In-Reply-To: <21223@nixpkgs.nixlore.dev>
References: <21223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21223/commits/54f460a585036832ba165b9a77f121effc086692
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cpp-ethereum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/cpp-ethereum/default.nix b/pkgs/applications/misc/cpp-ethereum/default.nix
index 3cc334c6765b..150c900ba9fb 100644
--- a/pkgs/applications/misc/cpp-ethereum/default.nix
+++ b/pkgs/applications/misc/cpp-ethereum/default.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
   dontStrip = true;
 
   meta = with stdenv.lib; {
-    decription = "Ethereum C++ client";
+    description = "Ethereum C++ client";
     homepage = https://github.com/ethereum/cpp-ethereum;
     license = licenses.gpl3;
     maintainers = with maintainers; [ artuuge ];
