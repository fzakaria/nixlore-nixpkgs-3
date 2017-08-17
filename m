From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dns-root-data: use https
Date: Thu, 17 Aug 2017 12:12:48 +0000
Message-ID: <28340.patch.afc8405a7a3c@nixpkgs.nixlore.dev>
In-Reply-To: <28340@nixpkgs.nixlore.dev>
References: <28340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28340/commits/afc8405a7a3ca7386e5ef442ee06aaac1ef978fe
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/dns-root-data/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/misc/dns-root-data/default.nix b/pkgs/data/misc/dns-root-data/default.nix
index 1786d877dbc2..3d3bca29d15f 100644
--- a/pkgs/data/misc/dns-root-data/default.nix
+++ b/pkgs/data/misc/dns-root-data/default.nix
@@ -3,7 +3,7 @@
 let
 
   rootHints = fetchurl {
-    url = "http://www.internic.net/domain/named.root";
+    url = "https://www.internic.net/domain/named.root";
     sha256 = "0qsyxpj5b3i7n162qfyv76ljqbvnwjii7jk8mpfinklx0sk01473";
   };
 
