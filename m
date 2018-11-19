From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lmodern: fix hash
Date: Mon, 19 Nov 2018 11:14:04 +0000
Message-ID: <50709.patch.b8089b43e633@nixpkgs.nixlore.dev>
In-Reply-To: <50709@nixpkgs.nixlore.dev>
References: <50709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50709/commits/b8089b43e633ac45fbc27af1838496023f453674
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/lmodern/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/lmodern/default.nix b/pkgs/data/fonts/lmodern/default.nix
index a97e8bdc5eb2..c408aae9c0ef 100644
--- a/pkgs/data/fonts/lmodern/default.nix
+++ b/pkgs/data/fonts/lmodern/default.nix
@@ -17,7 +17,7 @@ fetchzip {
     ln -s -r $out/texmf* $out/share/
   '';
 
-  sha256 = "0f3nszrvs1nqyhsvjgrnnlam72sz741fyggg9261n9slrkql1jja";
+  sha256 = "11f10qnp8a435lhh19zc2znlf9q4isynmvjmvr63g5n5fhvhc192";
 
   meta = {
     description = "Latin Modern font";
