From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/hylafax: show correct option in warning message.
Date: Sun, 05 Aug 2018 10:18:12 +0000
Message-ID: <44496.patch.c8ccc433dfe3@nixpkgs.nixlore.dev>
In-Reply-To: <44496@nixpkgs.nixlore.dev>
References: <44496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44496/commits/c8ccc433dfe372164387504587596defcf0b8578
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/hylafax/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/hylafax/default.nix b/nixos/modules/services/networking/hylafax/default.nix
index 6e28e8c5d8bc..4c63b822d165 100644
--- a/nixos/modules/services/networking/hylafax/default.nix
+++ b/nixos/modules/services/networking/hylafax/default.nix
@@ -21,7 +21,7 @@
       message = ''
         HylaFAX cannot be used without modems.
         Please define at least one modem with
-        <option>config.services.hylafax</option>.
+        <option>config.services.hylafax.modems</option>.
       '';
     }];
   };
