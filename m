From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] haskell-{hlint,hoogle}: drop obsolete overrides
Date: Thu, 26 Apr 2018 01:12:47 +0000
Message-ID: <39515.patch.7724ead28639@nixpkgs.nixlore.dev>
In-Reply-To: <39515@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515/commits/7724ead286392d37b3f11813a5c79b6720236b25
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 600670c9140b..eb419957561e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1027,9 +1027,6 @@ self: super: {
     indexed-list-literals = self.indexed-list-literals_0_2_0_0;
   };
 
-  # Both need a more up-to-date version
-  hlint = super.hlint.override { extra = self.extra_1_6_6; };
-  hoogle = super.hoogle.override { extra = self.extra_1_6_6; };
 }
 
 //
