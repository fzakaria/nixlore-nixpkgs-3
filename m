From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-extensions.findcrypt: 3.2.0 -> 3.2.1
Date: Sat, 02 Jan 2027 09:16:47 +0000
Message-ID: <610495.patch.65d77e3f46a6@nixpkgs.nixlore.dev>
In-Reply-To: <610495@nixpkgs.nixlore.dev>
References: <610495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610495/commits/65d77e3f46a62e40ee99cc914f1eb1fe5464ad7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102091647.XORVyf0MkIdPL5YXfxP6KzmF5Kqg-nO_MCXUS_hh_pI@z>

---
 pkgs/by-name/gh/ghidra/extensions/findcrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghidra/extensions/findcrypt/default.nix b/pkgs/by-name/gh/ghidra/extensions/findcrypt/default.nix
index 5655f39934a0..c6adc3c72493 100644
--- a/pkgs/by-name/gh/ghidra/extensions/findcrypt/default.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/findcrypt/default.nix
@@ -5,13 +5,13 @@
 }:
 buildGhidraExtension (finalAttrs: {
   pname = "findcrypt";
-  version = "3.2.0";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "antoniovazquezblanco";
     repo = "GhidraFindcrypt";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6QtvzJF1SoDnwf3Nzg3xDMSHbOTCC48TfxkNm9TOEAs=";
+    hash = "sha256-kupjwvZvAQN5eBN0sshkvxxmvGMS6Ey6Z/yPT/ve0+8=";
   };
 
   meta = {
