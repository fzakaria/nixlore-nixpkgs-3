From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] synergy: fix syntax
Date: Sun, 10 Sep 2017 20:56:08 +0000
Message-ID: <29220.patch.d4e56e4f261e@nixpkgs.nixlore.dev>
In-Reply-To: <29220@nixpkgs.nixlore.dev>
References: <29220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29220/commits/d4e56e4f261ec6be7d92569be1d251b8060993c0
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/synergy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
index b90cc6b90c81..93cac122efbd 100644
--- a/nixos/modules/services/misc/synergy.nix
+++ b/nixos/modules/services/misc/synergy.nix
@@ -53,6 +53,7 @@ in
             ~/.synergy/SSL/Fingerprints/TrustedServers.txt.  Please refer to
             the synergy wiki for details.
           '';
+        };
       };
 
       server = {
