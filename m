From: "Edward Amsden" <edward.amsden@plowtech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/digital-ocean-image: add arianvp to maintainer list
Date: Thu, 28 Mar 2019 00:53:33 +0000
Message-ID: <58464.patch.f36ec610e603@nixpkgs.nixlore.dev>
In-Reply-To: <58464@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464/commits/f36ec610e60350d5b95fd5d06b365c1cb8b39540
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                       | 5 +++++
 nixos/modules/virtualisation/digital-ocean-config.nix | 2 +-
 nixos/modules/virtualisation/digital-ocean-image.nix  | 2 +-
 nixos/modules/virtualisation/digital-ocean-init.nix   | 2 +-
 4 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index de8d00f94337..b3ec9eb479d8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -405,6 +405,11 @@
     github = "ardumont";
     name = "Antoine R. Dumont";
   };
+  arianvp = {
+    email = "arian.vanputten@gmail.com";
+    name = "Arian van Putten";
+    github = "arianvp";
+  };
   aristid = {
     email = "aristidb@gmail.com";
     github = "aristidb";
diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
index 4392e7cd7220..f375286d00cf 100644
--- a/nixos/modules/virtualisation/digital-ocean-config.nix
+++ b/nixos/modules/virtualisation/digital-ocean-config.nix
@@ -148,6 +148,6 @@ with lib;
       };
 
     };
-  meta.maintainers = with maintainers; [ eamsden ];
+  meta.maintainers = with maintainers; [ arianvp eamsden ];
 }
 
diff --git a/nixos/modules/virtualisation/digital-ocean-image.nix b/nixos/modules/virtualisation/digital-ocean-image.nix
index 5caa27717978..5eace7b76b9a 100644
--- a/nixos/modules/virtualisation/digital-ocean-image.nix
+++ b/nixos/modules/virtualisation/digital-ocean-image.nix
@@ -53,6 +53,6 @@ in
 
   };
 
-  meta.maintainers = with maintainers; [ eamsden ];
+  meta.maintainers = with maintainers; [ arianvp eamsden ];
 
 }
diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
index 0cb2d58cf53d..afe88bba00d4 100644
--- a/nixos/modules/virtualisation/digital-ocean-init.nix
+++ b/nixos/modules/virtualisation/digital-ocean-init.nix
@@ -59,5 +59,5 @@ with lib;
         '';
     };
   };
-  meta.maintainers = with maintainers; [ eamsden ];
+  meta.maintainers = with maintainers; [ arianvp eamsden ];
 }
