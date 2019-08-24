From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ldns: add meta.binPath
Date: Sat, 24 Aug 2019 14:40:20 +0000
Message-ID: <67392.patch.455a6e3b0ca9@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392/commits/455a6e3b0ca90507303ce1368a70d0982690497c
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ldns/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/ldns/default.nix b/pkgs/development/libraries/ldns/default.nix
index 74ac59fef283..6d6ba014e66c 100644
--- a/pkgs/development/libraries/ldns/default.nix
+++ b/pkgs/development/libraries/ldns/default.nix
@@ -46,5 +46,6 @@ stdenv.mkDerivation rec {
     homepage = http://www.nlnetlabs.nl/projects/ldns/;
     platforms = platforms.unix;
     maintainers = with maintainers; [ dtzWill ];
+    binPath = "/bin/ldns";
   };
 }
