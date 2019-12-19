From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/modules/virtualisation/vagrant-guest.nix
Date: Thu, 19 Dec 2019 22:44:44 +0000
Message-ID: <76071.patch.d6daf4509202@nixpkgs.nixlore.dev>
In-Reply-To: <76071@nixpkgs.nixlore.dev>
References: <76071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76071/commits/d6daf4509202fcfec5fdc0d0d19c1a3fccfdcd32
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 nixos/modules/virtualisation/vagrant-guest.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/vagrant-guest.nix b/nixos/modules/virtualisation/vagrant-guest.nix
index 4778fd318910..dff4ebb2049b 100644
--- a/nixos/modules/virtualisation/vagrant-guest.nix
+++ b/nixos/modules/virtualisation/vagrant-guest.nix
@@ -31,8 +31,7 @@
     ];
   };
 
-  security.sudo.configFile =
-    ''
+  security.sudo.configFile = ''
       Defaults:root,%wheel env_keep+=LOCALE_ARCHIVE
       Defaults:root,%wheel env_keep+=NIX_PATH
       Defaults:root,%wheel env_keep+=TERMINFO_DIRS
