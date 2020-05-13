From: "Sebastien Bariteau" <bariteau@tehama.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix hash values
Date: Wed, 13 May 2020 01:02:05 +0000
Message-ID: <87710.patch.08d391fc41a5@nixpkgs.nixlore.dev>
In-Reply-To: <87710@nixpkgs.nixlore.dev>
References: <87710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87710/commits/08d391fc41a50230744e1498839b4226b44b9255
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/the-way/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/the-way/default.nix b/pkgs/development/tools/the-way/default.nix
index ed82b44534af..99b0e4cd1897 100644
--- a/pkgs/development/tools/the-way/default.nix
+++ b/pkgs/development/tools/the-way/default.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage rec {
     sha256 = "02aa4iwwi89r6sj1q5sj74n2cy1rj94yfh39cp97zlx4lam9pj6b";
   };
 
-  cargoSha256 = "1360ls1i5v0x4ksmrzhvh5mvpl1fx8zr8w3sp9rs8hqkrxa78qfa";
+  cargoSha256 = "09d9gaa83djfkfdx3m4d3kkq550q8y67wb292mrj4xb0kcfrhnpq";
   checkFlags = "--test-threads=1";
 
   meta = with stdenv.lib; {
